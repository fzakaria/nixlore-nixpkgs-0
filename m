From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] j2cli: drop
Date: Tue, 26 May 2026 20:39:06 +0000
Message-ID: <523688.rc3306710103@nixpkgs.nixlore.dev>
In-Reply-To: <523688.patch.d0607e86fb5a@nixpkgs.nixlore.dev>
References: <523688@nixpkgs.nixlore.dev> <523688.patch.d0607e86fb5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523688#discussion_r3306710103
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yadm/package.nix b/pkgs/by-name/ya/yadm/package.nix
> @@ -100,7 +97,7 @@ resholve.mkDerivation (finalAttrs: {
>          # see head comment
>          # "$GIT_CRYPT_PROGRAM" = [ "git-crypt" ];
>          # "$TRANSCRYPT_PROGRAM" = [ "transcrypt" ];
> -        "$J2CLI_PROGRAM" = lib.optional withJ2 "j2";
> +        "$J2CLI_PROGRAM" = [ ];

```suggestion
```

This is for rewriting the variable. Shouldn't be needed if we're just leaving the variable as-is.
