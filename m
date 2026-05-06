From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.prefect: 3.5.0 -> 3.7.0
Date: Wed, 06 May 2026 23:25:38 +0000
Message-ID: <514306.rc3198104843@nixpkgs.nixlore.dev>
In-Reply-To: <514306.patch.ceeb4f09855d@nixpkgs.nixlore.dev>
References: <514306@nixpkgs.nixlore.dev> <514306.patch.ceeb4f09855d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514306#discussion_r3198104843
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydocket/default.nix b/pkgs/development/python-modules/pydocket/default.nix
> @@ -9,63 +9,62 @@
> [...]
> +  optional-dependencies = {
> +    metrics = [
> +      opentelemetry-sdk
> +    ];
> +  };
>  
> -  # All tests require internet access
> -  doCheck = false;

If the rests are still not enabled, then leave the explicit `doCheck = false`.
