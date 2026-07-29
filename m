From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devd: fix version
Date: Wed, 29 Jul 2026 11:20:34 +0000
Message-ID: <546919.rc3673682369@nixpkgs.nixlore.dev>
In-Reply-To: <546919.patch.1af89da3856b@nixpkgs.nixlore.dev>
References: <546919@nixpkgs.nixlore.dev> <546919.patch.1af89da3856b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546919#discussion_r3673682369
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/devd/package.nix b/pkgs/by-name/de/devd/package.nix
> @@ -7,7 +7,7 @@
>  
>  buildGoModule {
>    pname = "devd";
> -  version = "unstable-2020-04-27";
> +  version = "0.9-unstable-2020-04-26";

```suggestion
  version = "0.9-unstable-2020-04-27";
```
