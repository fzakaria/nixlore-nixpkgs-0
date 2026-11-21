From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] google-fonts: 0-unstable-2026-03-13 -> 0-unstable-2026-11-08
Date: Sat, 21 Nov 2026 16:43:40 +0000
Message-ID: <586187.rc4653715498@nixpkgs.nixlore.dev>
In-Reply-To: <586187.patch.d9be26f4249d@nixpkgs.nixlore.dev>
References: <586187@nixpkgs.nixlore.dev> <586187.patch.d9be26f4249d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586187#discussion_r4653715498
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/google-fonts/package.nix b/pkgs/by-name/go/google-fonts/package.nix
> @@ -66,7 +69,17 @@ stdenvNoCC.mkDerivation {
> [...]
> +  '';
> +
> +  passthru.updateScript = nix-update-script {
> +    extraArgs = [
> +      "--version=branch"
> +      "--version-regex=(0-unstable-.*)"
> +    ];
> +  };

is this tested? The regex doesn't look right to me
