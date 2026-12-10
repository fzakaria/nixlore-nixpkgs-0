From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: 2.6.9 -> 2.6.11
Date: Thu, 10 Dec 2026 20:47:03 +0000
Message-ID: <597534.rc4878983348@nixpkgs.nixlore.dev>
In-Reply-To: <597534.patch.58db6ea4c877@nixpkgs.nixlore.dev>
References: <597534@nixpkgs.nixlore.dev> <597534.patch.58db6ea4c877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597534#discussion_r4878983348
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/sbcl/default.nix b/pkgs/development/compilers/sbcl/default.nix
> @@ -247,7 +247,7 @@ stdenv.mkDerivation (finalAttrs: {
>      "--prefix=$out"
>      "--xc-host=${lib.escapeShellArg bootstrapLisp'}"
>    ]
> -  ++ map (x: "--with-${x}") finalAttrs.enableFeatures
> +  ++ map (x: "--with%-${x}") finalAttrs.enableFeatures

what is this, just for my info? Looks like an accidental typo?
