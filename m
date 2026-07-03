From: "eana" <eana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentofu-mcp-server: 1.0.0 -> 1.0.0-unstable-2026-06-09, pnpm_8 -> pnpm_10
Date: Fri, 03 Jul 2026 14:11:58 +0000
Message-ID: <538087.rc3520385079@nixpkgs.nixlore.dev>
In-Reply-To: <538087.rc3519603177@nixpkgs.nixlore.dev>
References: <538087@nixpkgs.nixlore.dev> <538087.rc3519603177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538087#discussion_r3520385079
X-GitHub-Login: eana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opentofu-mcp-server/package.nix b/pkgs/by-name/op/opentofu-mcp-server/package.nix
> @@ -54,12 +54,12 @@ stdenv.mkDerivation (finalAttrs: {
>      runHook postInstall
>    '';
>  
> -  passthru.updateScript = nix-update-script { };
> +  passthru.updateScript = unstableGitUpdater { };

Done
