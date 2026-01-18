From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] halide: 19.0.0 -> 21.0.0
Date: Sun, 18 Jan 2026 22:59:53 +0000
Message-ID: <481268.rc2702796236@nixpkgs.nixlore.dev>
In-Reply-To: <481268.patch.cca086b80353@nixpkgs.nixlore.dev>
References: <481268@nixpkgs.nixlore.dev> <481268.patch.cca086b80353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481268#discussion_r2702796236
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/halide/package.nix b/pkgs/by-name/ha/halide/package.nix
> @@ -1,10 +1,9 @@
>  {
> -  stdenv,
> -  llvmPackages,
>    lib,
> +  stdenv,
> +  llvmPackages_19,

release notes claim

```
LLVM 19 and below are no longer supported, in keeping with our support policy.
```

https://github.com/halide/Halide/releases/tag/v21.0.0

21 should work ?
