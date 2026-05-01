From: "bew" <bew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nim: huge refactor of packages
Date: Fri, 01 May 2026 09:44:09 +0000
Message-ID: <496960.rc3172781415@nixpkgs.nixlore.dev>
In-Reply-To: <496960.patch.80f829b69a5c@nixpkgs.nixlore.dev>
References: <496960@nixpkgs.nixlore.dev> <496960.patch.80f829b69a5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496960#discussion_r3172781415
X-GitHub-Login: bew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mosdepth/package.nix b/pkgs/by-name/mo/mosdepth/package.nix
> @@ -7,15 +7,13 @@
>  
>  buildNimPackage (finalAttrs: {
>    pname = "mosdepth";
> -  version = "0.3.13";
> -
> -  requiredNimVersion = 1;

so does this package still work with nim 2.x ? otherwise you should mark it as broken I think 🤔
