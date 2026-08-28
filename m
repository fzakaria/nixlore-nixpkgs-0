From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pokego: 0.5.2 -> 0.5.6
Date: Fri, 28 Aug 2026 13:08:02 +0000
Message-ID: <556709.rc3880821102@nixpkgs.nixlore.dev>
In-Reply-To: <556709.patch.170d4908c7be@nixpkgs.nixlore.dev>
References: <556709@nixpkgs.nixlore.dev> <556709.patch.170d4908c7be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556709#discussion_r3880821102
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pokego/package.nix b/pkgs/by-name/po/pokego/package.nix
> @@ -1,25 +1,29 @@
> [...]
>    fetchFromGitHub,
>    installShellFiles,
>    nix-update-script,
> +  go_1_27,
>  }:
>  
> -buildGoModule (finalAttrs: {
> +(buildGoModule.override { go = go_1_27; }) (finalAttrs: {

```suggestion
buildGo127Module (finalAttrs: {
```
