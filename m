From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ycmd: unstable-2023-11-06 -> unstable-2025-06-16
Date: Mon, 04 Aug 2025 14:39:54 +0000
Message-ID: <430772.rc2251711192@nixpkgs.nixlore.dev>
In-Reply-To: <430772.patch.4d48a4e93b9f@nixpkgs.nixlore.dev>
References: <430772@nixpkgs.nixlore.dev> <430772.patch.4d48a4e93b9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430772#discussion_r2251711192
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yc/ycmd/package.nix b/pkgs/by-name/yc/ycmd/package.nix
> @@ -21,15 +21,15 @@
>  
>  stdenv.mkDerivation {
>    pname = "ycmd";
> -  version = "unstable-2023-11-06";
> +  version = "unstable-2025-06-16";
>    disabled = !python3.isPy3k;

```suggestion
```
python2 is super duper EOL at this point
