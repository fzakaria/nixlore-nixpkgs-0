From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nuspell: build man pages in separate derivation
Date: Sat, 30 Aug 2025 20:16:52 +0000
Message-ID: <437567.c3239520765@nixpkgs.nixlore.dev>
In-Reply-To: <437567@nixpkgs.nixlore.dev>
References: <437567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437567#issuecomment-3239520765
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but now I kind of wonder if maybe there could be a change to `mkDerivation` to allow `outputs` to work exactly like this, but without needing to use `passthru`.

You mean like... I can pass a separate derivation to `outputs` instead of a string, and then this will internally be moved to a passthru? Interesting thought.
