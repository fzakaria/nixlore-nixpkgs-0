From: "notklea" <notklea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libnfs: `__structuredAtts`, `strictDeps`, `meta.license`, `outputs`
Date: Thu, 16 Jul 2026 00:13:35 +0000
Message-ID: <541055.rc3591622088@nixpkgs.nixlore.dev>
In-Reply-To: <541055.patch.02c1c1f4ee9b@nixpkgs.nixlore.dev>
References: <541055@nixpkgs.nixlore.dev> <541055.patch.02c1c1f4ee9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541055#discussion_r3591622088
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libnfs/package.nix b/pkgs/by-name/li/libnfs/package.nix
> @@ -22,15 +22,22 @@ stdenv.mkDerivation (finalAttrs: {
>      "-DENABLE_MULTITHREADING=ON"
>    ];
>  
> +  __srtucturedAtts = true;

```suggestion
  __structuredAttrs = true;
```
Typo :)
