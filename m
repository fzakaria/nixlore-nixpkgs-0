From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jtdx: fix invalid unstable version scheme
Date: Fri, 25 Sep 2026 17:41:57 +0000
Message-ID: <565856.rc4107104150@nixpkgs.nixlore.dev>
In-Reply-To: <565856.patch.044f3112a2a3@nixpkgs.nixlore.dev>
References: <565856@nixpkgs.nixlore.dev> <565856.patch.044f3112a2a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565856#discussion_r4107104150
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jt/jtdx/package.nix b/pkgs/by-name/jt/jtdx/package.nix
> @@ -6,7 +6,7 @@
>  }:
>  wsjtx.overrideAttrs (old: {
>    pname = "jtdx";
> -  version = "unstable-2022-03-01";
> +  version = "159";
>    src = fetchgit {
>      url = "https://github.com/jtdx-project/jtdx.git";
>      rev = "2a0e2bea8c66c9ca94d2ea8034cf83a68cfa40eb";

```suggestion
    tag = old.version;
```
