From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-helm: 3.19.1 -> 4.0.0
Date: Wed, 25 Mar 2026 07:28:18 +0000
Message-ID: <461007.rc2986319529@nixpkgs.nixlore.dev>
In-Reply-To: <461007.patch.f34ef5a650d4@nixpkgs.nixlore.dev>
References: <461007@nixpkgs.nixlore.dev> <461007.patch.f34ef5a650d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461007#discussion_r2986319529
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/default.nix b/pkgs/applications/networking/cluster/helm/default.nix
> @@ -5,26 +5,29 @@
> [...]
>    testers,
> +  writableTmpDirAsHomeHook,
>  }:
>  
>  buildGoModule (finalAttrs: {
>    pname = "kubernetes-helm";
> -  version = "3.19.1";
> +  version = "4.0.0";

Helm is at v4.1.1 now. Worth updating before merging.
