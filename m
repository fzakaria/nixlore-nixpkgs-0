From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] roomarranger: 10.2 -> 10.3.1
Date: Wed, 19 Nov 2025 12:27:24 +0000
Message-ID: <462991.rc2541803050@nixpkgs.nixlore.dev>
In-Reply-To: <462991.patch.c5ead102a59f@nixpkgs.nixlore.dev>
References: <462991@nixpkgs.nixlore.dev> <462991.patch.c5ead102a59f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462991#discussion_r2541803050
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/roomarranger/package.nix b/pkgs/by-name/ro/roomarranger/package.nix
> @@ -28,11 +28,11 @@ in
> [...]
>    pname = "roomarranger";
> -  version = "10.2";
> +  version = "10.3";
>  
>    src = fetchurl {
> -    url = "https://f000.backblazeb2.com/file/rooarr/rooarr1020-linux64.tar.gz";
> -    hash = "sha256-24AGP2le5HfcVMlqDjiMRcRWKU/zjACV7KzJlVWMpkw=";
> +    url = "https://f000.backblazeb2.com/file/rooarr/rooarr1030-linux64.tar.gz";

```suggestion
    url = "https://f000.backblazeb2.com/file/rooarr/rooarr${lib.versions.major version}${lib.versions.minor version}0-linux64.tar.gz";
```
