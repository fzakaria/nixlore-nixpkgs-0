From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yosys: refactor
Date: Wed, 12 Aug 2026 15:04:27 +0000
Message-ID: <551816.rc3767630153@nixpkgs.nixlore.dev>
In-Reply-To: <551816.patch.a9d8fec5e868@nixpkgs.nixlore.dev>
References: <551816@nixpkgs.nixlore.dev> <551816.patch.a9d8fec5e868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551816#discussion_r3767630153
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yo/yosys/package.nix b/pkgs/by-name/yo/yosys/package.nix
> @@ -79,13 +79,13 @@ let
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "YosysHQ";
>      repo = "yosys";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-sJaekoBnLEn7j56duQOFMkT4fELHNgkYCbcY6E8hgyA=";
> +    hash = "sha256-cf3L3Il717ReAcPTPNHZLwldDeCwuPqHYoxeQusBOOg=";
>      fetchSubmodules = true;

```suggestion
    fetchSubmodules = true;
    hash = "sha256-cf3L3Il717ReAcPTPNHZLwldDeCwuPqHYoxeQusBOOg=";
```
