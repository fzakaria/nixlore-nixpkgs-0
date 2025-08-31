From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.ffmpeg-progress-yield: 0.11.3 -> 1.0.2
Date: Sun, 31 Aug 2025 19:59:09 +0000
Message-ID: <438922.rc2312608270@nixpkgs.nixlore.dev>
In-Reply-To: <438922.patch.004a67c6bc6d@nixpkgs.nixlore.dev>
References: <438922@nixpkgs.nixlore.dev> <438922.patch.004a67c6bc6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438922#discussion_r2312608270
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ffmpeg-progress-yield/default.nix b/pkgs/development/python-modules/ffmpeg-progress-yield/default.nix
> @@ -12,16 +13,16 @@
> [...]
>  buildPythonPackage rec {
>    pname = "ffmpeg-progress-yield";
> -  version = "0.11.3";
> -  format = "setuptools";
> +  version = "1.0.2";
> +  pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
```

This is technically not needed anymore.
