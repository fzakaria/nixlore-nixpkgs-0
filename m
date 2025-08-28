From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.vllm: 0.9.1 -> 0.10.1.1
Date: Thu, 28 Aug 2025 10:53:48 +0000
Message-ID: <429117.rc2307032525@nixpkgs.nixlore.dev>
In-Reply-To: <429117.rc2307025625@nixpkgs.nixlore.dev>
References: <429117@nixpkgs.nixlore.dev> <429117.rc2307025625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429117#discussion_r2307032525
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
> @@ -478,6 +475,6 @@ buildPythonPackage rec {
>      ];
>      # ValueError: 'aimv2' is already used by a Transformers config, pick another name.
>      # Version bump ongoing in https://github.com/NixOS/nixpkgs/pull/429117
> -    broken = true;
> +    # broken = true;

Good catch! Done.
