From: "aftix" <aftix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: cannot use new nix CLI without flakes
Date: Thu, 14 Aug 2025 00:03:00 +0000
Message-ID: <433516.c3186230202@nixpkgs.nixlore.dev>
In-Reply-To: <433516@nixpkgs.nixlore.dev>
References: <433516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433516#issuecomment-3186230202
X-GitHub-Login: aftix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your "steps to reproduce" shows `nixos-rebuild --flake --file`, which should give an error because they're mutually exclusive. In the absence of flakes, `nix-build` and `nix build` will do the same thing. Why is it important which one `nixos-rebuild-ng` uses internally?
