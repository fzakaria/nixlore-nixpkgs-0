From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filebrowser: 2.44.1 -> 2.55.0 [CVE-2026-23849]
Date: Mon, 05 Jan 2026 13:38:23 +0000
Message-ID: <472639.rc2661529977@nixpkgs.nixlore.dev>
In-Reply-To: <472639.patch.c4d17a2ad0bd@nixpkgs.nixlore.dev>
References: <472639@nixpkgs.nixlore.dev> <472639.patch.c4d17a2ad0bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472639#discussion_r2661529977
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filebrowser/package.nix b/pkgs/by-name/fi/filebrowser/package.nix
> @@ -75,11 +79,11 @@ buildGoModule {
>      };
>    };
>  
> -  meta = {
> +  meta = with lib; {

```suggestion
  meta = {
```
It's not recommended to use `with lib;` there (#208242).
