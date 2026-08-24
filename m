From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] krr: 1.7.1 -> 1.28.0
Date: Mon, 24 Aug 2026 01:06:02 +0000
Message-ID: <502031.rc3840108358@nixpkgs.nixlore.dev>
In-Reply-To: <502031.rc3643351173@nixpkgs.nixlore.dev>
References: <502031@nixpkgs.nixlore.dev> <502031.rc3643351173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502031#discussion_r3840108358
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prometrix/default.nix b/pkgs/development/python-modules/prometrix/default.nix
> @@ -16,31 +12,34 @@
> [...]
> +    rev = "e84d6639226aea5f9ef1ea565d1932bf29807344";
> +    hash = "sha256-V4lG47vn+nXa1H8Tp/RsZ2KUk7HhojrzNZQBlnWL1eE=";
>    };
>  
>    pythonRelaxDeps = [
> -    "pydantic"
> -    "urllib3"
> +    # The upstream 0.5.x upper bound excludes the compatible nixpkgs version.

Upstream fixed the constraint in robusta-dev/prometrix@4f1f2be. I've updated Prometrix to 0.2.12 and removed the `prometheus-api-client` relaxation.
