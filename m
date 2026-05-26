From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] j2cli: drop
Date: Tue, 26 May 2026 20:39:27 +0000
Message-ID: <523688.rc3306712040@nixpkgs.nixlore.dev>
In-Reply-To: <523688.patch.d0607e86fb5a@nixpkgs.nixlore.dev>
References: <523688@nixpkgs.nixlore.dev> <523688.patch.d0607e86fb5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523688#discussion_r3306712040
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yadm/package.nix b/pkgs/by-name/ya/yadm/package.nix
> @@ -117,7 +114,7 @@ resholve.mkDerivation (finalAttrs: {
>          "$GPG_PROGRAM" = !withGpg;
>          "$OPENSSL_PROGRAM" = !withOpenssl;
>          "$AWK_PROGRAM" = !withAwk;
> -        "$J2CLI_PROGRAM" = !withJ2;
> +        "$J2CLI_PROGRAM" = false;

```suggestion
        "$J2CLI_PROGRAM" = true;
```

Since we aren't rewriting the variable anymore, we'll tell resholve it's okay as-is.
