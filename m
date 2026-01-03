From: "patchoulish" <patchoulish@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.uv-build: 0.9.9 -> 0.9.10
Date: Sat, 03 Jan 2026 15:17:38 +0000
Message-ID: <476385.c3707125884@nixpkgs.nixlore.dev>
In-Reply-To: <476385@nixpkgs.nixlore.dev>
References: <476385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476385#issuecomment-3707125884
X-GitHub-Login: patchoulish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @patchoulish the reason we're so careful with this is that we rebuild a huge amount of Python packages when this happens as `crytography-vectors`, which uses `uv-build`, is a dependency of `cryptography`.
> 
> These rebuilds are triggered despite all that is happening is a bit of file shuffling and wheel building, so a lot of work for not much change.

Right, that makes total sense. I was also unsure whether to jump to the latest release or just step forward to avoid any big surprises when that happened since my rationale for bumping was just so I could contribute a new package derivation that requires `uv-build >= 0.9.10`. Thanks for the heads up!
