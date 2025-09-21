From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mieru: 3.19.1 -> 3.19.2
Date: Sun, 21 Sep 2025 09:06:13 +0000
Message-ID: <441759.rc2366133779@nixpkgs.nixlore.dev>
In-Reply-To: <441759.patch.95a11e5a08d7@nixpkgs.nixlore.dev>
References: <441759@nixpkgs.nixlore.dev> <441759.patch.95a11e5a08d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441759#discussion_r2366133779
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mieru/package.nix b/pkgs/by-name/mi/mieru/package.nix
> @@ -1,18 +1,19 @@
> [...]
>    buildGoModule,
>    fetchFromGitHub,
>  }:
>  
>  buildGoModule rec {
>    pname = "mieru";
> -  version = "3.19.1";
> +  version = "3.19.2";

```suggestion
  version = "3.20.0";
```
