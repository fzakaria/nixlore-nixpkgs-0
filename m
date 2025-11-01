From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: warn for passthru.overrideModAttrs lost after overriding
Date: Sat, 01 Nov 2025 20:07:28 +0000
Message-ID: <434546.c3476754398@nixpkgs.nixlore.dev>
In-Reply-To: <434546@nixpkgs.nixlore.dev>
References: <434546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434546#issuecomment-3476754398
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I decided to make this passthru non-overridable in #457308 (by setting it on the right of `//`), I guess I'll need to revert this too?
