From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] _2bwm: migrate to by-name, switch to finalAttrs, strictDeps, structuredAttrs
Date: Sun, 25 Oct 2026 17:30:09 +0000
Message-ID: <537812.rc4371716143@nixpkgs.nixlore.dev>
In-Reply-To: <537812.patch.908cb40c7ed9@nixpkgs.nixlore.dev>
References: <537812@nixpkgs.nixlore.dev> <537812.patch.908cb40c7ed9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537812#discussion_r4371716143
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_2/_2bwm/package.nix b/pkgs/by-name/_2/_2bwm/package.nix
> @@ -2,7 +2,7 @@
>    lib,
>    stdenv,
>    fetchFromGitHub,
> -  patches,
> +  config,

```suggestion
  config,
  patches ? config."2bwm".patches
```
