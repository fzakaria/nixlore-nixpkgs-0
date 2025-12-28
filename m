From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rtkit: 0.13 -> 0.14, refactor; nixos/rtkit: refactor
Date: Sun, 28 Dec 2025 12:39:56 +0000
Message-ID: <470633.rc2649678038@nixpkgs.nixlore.dev>
In-Reply-To: <470633.patch.00a0f7b73955@nixpkgs.nixlore.dev>
References: <470633@nixpkgs.nixlore.dev> <470633.patch.00a0f7b73955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470633#discussion_r2649678038
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rt/rtkit/package.nix b/pkgs/by-name/rt/rtkit/package.nix
> @@ -52,14 +49,23 @@ stdenv.mkDerivation {
> [...]
> +      "sysusersdir = '${placeholder "out"}/lib/sysusers.d'"
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
>    meta = {
> -    homepage = "https://github.com/heftig/rtkit";
> +    homepage = "https://github.com/pipewire/rtkit";

https://gitlab.freedesktop.org/pipewire/rtkit
