From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailsnitch: init at 1.4.0
Date: Tue, 06 Jan 2026 13:40:50 +0000
Message-ID: <477405.rc2664964977@nixpkgs.nixlore.dev>
In-Reply-To: <477405.patch.c52675475c1b@nixpkgs.nixlore.dev>
References: <477405@nixpkgs.nixlore.dev> <477405.patch.c52675475c1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477405#discussion_r2664964977
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tailsnitch/package.nix b/pkgs/by-name/ta/tailsnitch/package.nix
> @@ -0,0 +1,42 @@
> +{
> +  lib,
> +  buildGo125Module,
> +  fetchFromGitHub,
> +  versionCheckHook,
> +}:
> +buildGo125Module (finalAttrs: {

```suggestion
  buildGoModule,
  fetchFromGitHub,
  versionCheckHook,
}:
buildGoModule (finalAttrs: {
```
thats the current default
