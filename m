From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] discourse: 2026.7.1 -> 2026.8.0
Date: Sat, 26 Sep 2026 14:39:30 +0000
Message-ID: <556752.c5847134557@nixpkgs.nixlore.dev>
In-Reply-To: <556752@nixpkgs.nixlore.dev>
References: <556752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556752#issuecomment-5847134557
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Something to note is that this takes the package off the ESR version, without providing an ESR alternative. Is this something that people care about? Or was the package only stuck on the last ESR, v2026.1.x, because it was unable to be updated?

It was on ESR because maintenance has been difficult again and again and we'd rather take an ESR release into a stable release than anything else.

> This may be my last contribution to the discourse module, as I'm migrating my forum to a different server which isn't running nix. Hopefully someone else can take over from here.

That's sad to hear. This package is also used for discourse.nixos.org, so we have to keep it alive one way or another.
