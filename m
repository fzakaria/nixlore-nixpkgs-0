From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jprq: init at 2.4
Date: Sat, 04 Oct 2025 22:35:50 +0000
Message-ID: <445748.rc2404193705@nixpkgs.nixlore.dev>
In-Reply-To: <445748.patch.fdb325008080@nixpkgs.nixlore.dev>
References: <445748@nixpkgs.nixlore.dev> <445748.patch.fdb325008080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445748#discussion_r2404193705
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jp/jprq/package.nix b/pkgs/by-name/jp/jprq/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  pname = "jprq";
> +  version = "2.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "azimjohn";
> +    repo = "jprq";
> +    tag = version;
> +    hash = "sha256-0+ope89NTODwFVNifXtq+yVLMMcf0bQT/XF3KyTfB0U=";

```suggestion
    hash = "sha256-aOsknEmNXSOKwmCQtm5mibrw9VKpb7uOdOZsivYsz+g=";
```

```
source-aarch64-linux> building '/nix/store/3lv1w5c2rafmmddzfcqsagln3j3wrp2p-source.drv'
source-aarch64-linux>
source-aarch64-linux> trying https://github.com/azimjohn/jprq/archive/refs/tags/2.4.tar.gz
source-aarch64-linux>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source-aarch64-linux>                                  Dload  Upload   Total   Spent    Left  Speed
source-aarch64-linux>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
source-aarch64-linux> 100 41032    0 41032    0     0  49354      0 --:--:-- --:--:-- --:--:-- 49354
source-aarch64-linux> unpacking source archive /nix/var/nix/builds/nix-41303-1591731239/download.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/3lv1w5c2rafmmddzfcqsagln3j3wrp2p-source.drv':
         specified: sha256-0+ope89NTODwFVNifXtq+yVLMMcf0bQT/XF3KyTfB0U=
            got:    sha256-aOsknEmNXSOKwmCQtm5mibrw9VKpb7uOdOZsivYsz+g=
```
