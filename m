From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gui-for-singbox: 1.19.0 -> 1.21.0
Date: Sat, 14 Mar 2026 09:51:21 +0000
Message-ID: <499782.rc2935053666@nixpkgs.nixlore.dev>
In-Reply-To: <499782.patch.18e478f0ca0e@nixpkgs.nixlore.dev>
References: <499782@nixpkgs.nixlore.dev> <499782.patch.18e478f0ca0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499782#discussion_r2935053666
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gu/gui-for-singbox/package.nix b/pkgs/by-name/gu/gui-for-singbox/package.nix
> @@ -80,7 +81,7 @@ let
>    });
>  in
>  
> -buildGoModule {
> +(buildGoModule.override { go = go_1_26; }) {

```suggestion
buildGo126Module {
```
