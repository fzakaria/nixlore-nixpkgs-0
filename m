From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] filterpath: 1.0.3 -> 1.0.4
Date: Sat, 03 Jan 2026 02:34:58 +0000
Message-ID: <476477.rc2658664305@nixpkgs.nixlore.dev>
In-Reply-To: <476477.patch.cacaf6d7b154@nixpkgs.nixlore.dev>
References: <476477@nixpkgs.nixlore.dev> <476477.patch.cacaf6d7b154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476477#discussion_r2658664305
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filterpath/package.nix b/pkgs/by-name/fi/filterpath/package.nix
> @@ -5,13 +5,13 @@
> [...]
> +  version = "1.0.4";
>  
>    src = fetchFromGitHub {
>      owner = "Sigmanificient";
>      repo = "filterpath";
>      tag = finalAttrs.version;
> -    hash = "sha256-GW8f3o7D5ddHQ8WZvds6rcsKPmlTSr/w4k2mU7oR6aM=";
> +    hash = "";

```suggestion
    hash = "sha256-foewyznmwowh2tynysvoa+spvh4qlxnjlko+/zfinik=";
```
