From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gxmatcheq-lv2: mark as linux-only
Date: Wed, 12 Nov 2025 20:23:21 +0000
Message-ID: <460919.rc2519705860@nixpkgs.nixlore.dev>
In-Reply-To: <460919.rc2518385256@nixpkgs.nixlore.dev>
References: <460919@nixpkgs.nixlore.dev> <460919.rc2518385256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460919#discussion_r2519705860
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gx/gxmatcheq-lv2/package.nix b/pkgs/by-name/gx/gxmatcheq-lv2/package.nix
> @@ -43,5 +43,6 @@ buildStdenv.mkDerivation (finalAttrs: {
>      description = "Matching Equalizer to apply EQ curve from one source to another source";
>      maintainers = with lib.maintainers; [ magnetophon ];
>      license = lib.licenses.gpl3;
> +    broken = stdenv.hostPlatform.isDarwin;

> I would not be confident to make an upstream issue, since I do not understand the error and I don't have a mac.

OK I understand. Some Nixpkgs contributors have access to the [community builders](https://nix-community.org/community-builders/). If you are not keen enough to make this package support Darwin, it is perfectly OK not to open this issue. So in short: Just write something there :).
