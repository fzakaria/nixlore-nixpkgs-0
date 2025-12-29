From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] mgccli: added
Date: Mon, 29 Dec 2025 10:10:47 +0000
Message-ID: <474912.rc2650629993@nixpkgs.nixlore.dev>
In-Reply-To: <474912@nixpkgs.nixlore.dev>
References: <474912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474912#discussion_r2650629993
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mg/mgccli/package.nix b/pkgs/by-name/mg/mgccli/package.nix
> @@ -0,0 +1,49 @@
> +{
> +  stdenv,
> +  pkgs,

```suggestion
  buildGoModule,
```
not use pkgs, also add others
