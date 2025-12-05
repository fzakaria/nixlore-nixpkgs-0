From: "ScOut3R" <ScOut3R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helm-values-schema-json: init at 2.3.1
Date: Fri, 05 Dec 2025 01:21:21 +0000
Message-ID: <467659.rc2591096587@nixpkgs.nixlore.dev>
In-Reply-To: <467659.rc2590457104@nixpkgs.nixlore.dev>
References: <467659@nixpkgs.nixlore.dev> <467659.rc2590457104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467659#discussion_r2591096587
X-GitHub-Login: ScOut3R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/plugins/helm-values-schema-json.nix b/pkgs/applications/networking/cluster/helm/plugins/helm-values-schema-json.nix
> @@ -0,0 +1,45 @@
> +{
> +  buildGoModule,
> +  fetchFromGitHub,
> +  lib,
> +}:
> +
> +buildGoModule rec {

I looked at the other Helm plugin packages and none of them seem to be using `finalAttrs`. This is my very first package and I created it based on other Helm plugins in the repo.

I'll do more research to understand this recommendation.
