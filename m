From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpegthumbnailer: 2.2.3 -> 2.3.0
Date: Sat, 24 Jan 2026 00:26:43 +0000
Message-ID: <482819.rc2723266536@nixpkgs.nixlore.dev>
In-Reply-To: <482819.patch.7b153f91b659@nixpkgs.nixlore.dev>
References: <482819@nixpkgs.nixlore.dev> <482819.patch.7b153f91b659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482819#discussion_r2723266536
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ff/ffmpegthumbnailer/package.nix b/pkgs/by-name/ff/ffmpegthumbnailer/package.nix
> @@ -12,23 +11,15 @@
> [...]
>    pname = "ffmpegthumbnailer";
> -  version = "2.2.3";
> +  version = "v2.3.0";
>  
>    src = fetchFromGitHub {
>      owner = "dirkvdb";
>      repo = "ffmpegthumbnailer";
>      tag = finalAttrs.version;

```nix
version = "2.3.0";
...
tag = "v${finalAttrs.version}";
```
