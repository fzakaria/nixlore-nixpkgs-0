From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bicgl: fix version scheme
Date: Sun, 26 Jul 2026 01:26:41 +0000
Message-ID: <542408.rc3651438791@nixpkgs.nixlore.dev>
In-Reply-To: <542408.patch.dc0feca5115a@nixpkgs.nixlore.dev>
References: <542408@nixpkgs.nixlore.dev> <542408.patch.dc0feca5115a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542408#discussion_r3651438791
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bicgl/package.nix b/pkgs/by-name/bi/bicgl/package.nix
> @@ -9,14 +9,12 @@
> [...]
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation {
>    pname = "bicgl";
> -  version = "unstable-2018-04-06";
> -
> -  owner = "BIC-MNI";
> +  version = "1-3-60-unstable-2018-04-06";

```suggestion
  version = "1.3.60-unstable-2018-04-06";
```

https://github.com/BIC-MNI/bicgl/blob/76ae8dd84f105699df72df9f67df1c595dd3dce6/CMakeLists.txt#L38
