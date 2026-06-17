From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] citrix_workspace: 26.01.0.150 -> 26.04.0.73
Date: Wed, 17 Jun 2026 21:32:13 +0000
Message-ID: <529980.rc3431594121@nixpkgs.nixlore.dev>
In-Reply-To: <529980.patch.6d82d0dbab6e@nixpkgs.nixlore.dev>
References: <529980@nixpkgs.nixlore.dev> <529980.patch.6d82d0dbab6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529980#discussion_r3431594121
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1758,10 +1758,9 @@ with pkgs;
> [...]
>  
>    inherit (callPackage ../applications/networking/remote/citrix-workspace { })
> -    citrix_workspace_26_01_0
> -    citrix_workspace_25_08_10
> +    citrix_workspace_26_04_0
>      ;
> -  citrix_workspace = citrix_workspace_26_01_0;
> +  citrix_workspace = citrix_workspace_26_04_0;

Should we just get rid of the versioned attribute alltogether? It's not like we're realistically maintaining multiple versions right now or anytime soon, right?

This way we can avoid all the aliases that pile up...
