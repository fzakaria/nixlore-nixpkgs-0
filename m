From: "eureka-cpu" <eureka-cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wl-clipboard: fails to build on aarch64-darwin
Date: Sun, 28 Jun 2026 22:11:56 +0000
Message-ID: <536453.c4827554429@nixpkgs.nixlore.dev>
In-Reply-To: <536453@nixpkgs.nixlore.dev>
References: <536453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536453#issuecomment-4827554429
X-GitHub-Login: eureka-cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, 4 months ago darwin was added to `badPlatforms`: https://github.com/NixOS/nixpkgs/blame/nixos-26.05/pkgs/development/libraries/wayland/default.nix#L112 which broke my nix-darwin config after bumping nixpkgs unstable.
