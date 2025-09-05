From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadowsocks-v2ray-plugin: 1.3.1 -> 1.3.2-unstable-2025-09-05
Date: Fri, 05 Sep 2025 19:39:16 +0000
Message-ID: <440317.rc2325902145@nixpkgs.nixlore.dev>
In-Reply-To: <440317.patch.2e99f02952bb@nixpkgs.nixlore.dev>
References: <440317@nixpkgs.nixlore.dev> <440317.patch.2e99f02952bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440317#discussion_r2325902145
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shadowsocks-v2ray-plugin/package.nix b/pkgs/by-name/sh/shadowsocks-v2ray-plugin/package.nix
> @@ -6,26 +6,25 @@
> [...]
>  buildGoModule rec {
>    pname = "shadowsocks-v2ray-plugin";
> -  version = "1.3.1";
> -  # Version 1.3.2 has runtime failures with Go 1.19
> -  # https://github.com/NixOS/nixpkgs/issues/219343
> -  # https://github.com/shadowsocks/v2ray-plugin/issues/292
> -  # nixpkgs-update: no auto update
> +  version = "2025-09-05";

```suggestion
  version = "1.3.2-unstable-2025-09-05";
```
