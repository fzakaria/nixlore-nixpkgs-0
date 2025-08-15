From: "dmkhitaryan" <dmkhitaryan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flameshot: 12.1.0-unstable-2025-05-04 -> 13.0.1
Date: Fri, 15 Aug 2025 12:56:35 +0000
Message-ID: <431307.rc2278944676@nixpkgs.nixlore.dev>
In-Reply-To: <431307.rc2278794068@nixpkgs.nixlore.dev>
References: <431307@nixpkgs.nixlore.dev> <431307.rc2278794068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431307#discussion_r2278944676
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flameshot/package.nix b/pkgs/by-name/fl/flameshot/package.nix
> @@ -110,19 +111,25 @@ stdenv.mkDerivation {
> [...]
>    passthru = {
> -    updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
> +    updateScript = nix-update-script {
> +      extraArgs = [
> +        "flameshot"
> +        "--version-regex=v([0-9]+\\.[0-9]+\\.[0-9]+)"
> +      ];
> +    };

Noted, thanks!
