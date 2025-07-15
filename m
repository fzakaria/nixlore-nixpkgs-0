From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] fabric-servers: init at 1.14-1.21.7
Date: Tue, 15 Jul 2025 06:17:35 +0000
Message-ID: <425221.rc2206497066@nixpkgs.nixlore.dev>
In-Reply-To: <425221@nixpkgs.nixlore.dev>
References: <425221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425221#discussion_r2206497066
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/fabric-servers/default.nix b/pkgs/games/fabric-servers/default.nix
> @@ -0,0 +1,24 @@
> +{
> +  callPackage,
> +  lib,
> +  ...

```suggestion
```
Ellipses can only be in modules, `callPackage` can deal with arbitrary numbers of args
