From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sxhkd: modernize
Date: Tue, 28 Jul 2026 19:28:35 +0000
Message-ID: <546059.rc3668582768@nixpkgs.nixlore.dev>
In-Reply-To: <546059.patch.5ebfab17de5a@nixpkgs.nixlore.dev>
References: <546059@nixpkgs.nixlore.dev> <546059.patch.5ebfab17de5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546059#discussion_r3668582768
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sx/sxhkd/package.nix b/pkgs/by-name/sx/sxhkd/package.nix
> @@ -40,9 +41,13 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>  
>    strictDeps = true;
> +  _structuredAttrs = true;

```suggestion
  __structuredAttrs = true;
```
