From: "jodizzle" <jodizzle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passage: signal pass.withExtensions that we don't have passmenu to wrap
Date: Wed, 21 Oct 2026 14:26:38 +0000
Message-ID: <576816.c6318521528@nixpkgs.nixlore.dev>
In-Reply-To: <576816@nixpkgs.nixlore.dev>
References: <576816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576816#issuecomment-6318521528
X-GitHub-Login: jodizzle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah sorry, missed this.

IMO, if the base `pass` package tries to manage `passmenu` wrapping with `dmenuSupport` (which it does throughout the module), it'd be better for the various packages that lean on `pass` (like `passage`) to set `dmenuSupport` as needed.  But if that's too complicated for whatever reason, I'm fine with this.
