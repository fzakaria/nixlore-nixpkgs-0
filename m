From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ultrastar-creator: 2019-04-23 -> 1.3.1
Date: Tue, 05 May 2026 12:23:41 +0000
Message-ID: <513789.rc3188354563@nixpkgs.nixlore.dev>
In-Reply-To: <513789.patch.cf4caa0ae2bc@nixpkgs.nixlore.dev>
References: <513789@nixpkgs.nixlore.dev> <513789.patch.cf4caa0ae2bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513789#discussion_r3188354563
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ultrastar-creator/default.nix b/pkgs/tools/misc/ultrastar-creator/default.nix
> @@ -2,64 +2,109 @@
> [...]
> +  version = "1.3.1";
>  
>    src = fetchFromGitHub {
>      owner = "UltraStar-Deluxe";
>      repo = "UltraStar-Creator";
> -    rev = "36583b4e482b68f6aa949e77ef2744776aa587b1";
> -    sha256 = "1rzz04l7s7pxj74xam0cxlq569lfpgig35kpbsplq531d4007pc9";
> +    rev = version;

```suggestion
    tag = version;
```
