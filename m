From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvmPackages.clang-tools: use bash for wrapper
Date: Tue, 15 Sep 2026 02:26:43 +0000
Message-ID: <563394.rc4011362346@nixpkgs.nixlore.dev>
In-Reply-To: <563394.patch.5bf21ff317f3@nixpkgs.nixlore.dev>
References: <563394@nixpkgs.nixlore.dev> <563394.patch.5bf21ff317f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563394#discussion_r4011362346
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/clang-tools/default.nix b/pkgs/development/compilers/llvm/common/clang-tools/default.nix
> @@ -20,6 +21,8 @@ stdenv.mkDerivation (finalAttrs: {
>    strictDeps = true;
>    __structuredAttrs = true;
>  
> +  buildInputs = [ bash ];

```suggestion
  buildInputs = [ bashNonInteractive ];
```
perhaps?
