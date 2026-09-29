From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich-kiosk: 0.42.0 -> 0.43.1
Date: Tue, 29 Sep 2026 15:07:49 +0000
Message-ID: <560195.rc4135044525@nixpkgs.nixlore.dev>
In-Reply-To: <560195.patch.528fa38b1b38@nixpkgs.nixlore.dev>
References: <560195@nixpkgs.nixlore.dev> <560195.patch.528fa38b1b38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560195#discussion_r4135044525
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich-kiosk/package.nix b/pkgs/by-name/im/immich-kiosk/package.nix
> @@ -1,37 +1,37 @@
> [...]
>    nodejs,
>    fetchNpmDeps,
>    npmHooks,
>    go-task,
>  }:
>  
> -buildGoModule rec {
> +buildGoLatestModule rec {

```suggestion
buildGo127Module rec {
```
We do not want to update to always the latest go probably
