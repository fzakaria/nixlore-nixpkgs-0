From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] python3Packages.openai: 2.53.0 -> 3.14.1
Date: Sun, 04 Oct 2026 19:54:00 +0000
Message-ID: <564353.rc4179083206@nixpkgs.nixlore.dev>
In-Reply-To: <564353.rc4116356317@nixpkgs.nixlore.dev>
References: <564353@nixpkgs.nixlore.dev> <564353.rc4116356317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564353#discussion_r4179083206
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mrsqm/default.nix b/pkgs/development/python-modules/mrsqm/default.nix
> @@ -43,36 +50,26 @@ buildPythonPackage rec {
> [...]
> -  };
> +  pythonImportsCheck = [ "mrsqm" ];
>  
>    meta = {
>      description = "MrSQM (Multiple Representations Sequence Miner) is a time series classifier";
>      homepage = "https://pypi.org/project/mrsqm";
> -    changelog = "https://github.com/mlgig/mrsqm/releases/tag/v.${src.tag}";
> +    changelog = "https://github.com/mlgig/mrsqm/releases/tag/v.${finalAttrs.src.tag}";

Done
