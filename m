From: "picostove" <picostove@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flang: update support and add flang-rt
Date: Fri, 24 Oct 2025 19:33:18 +0000
Message-ID: <452306.rc2461767694@nixpkgs.nixlore.dev>
In-Reply-To: <452306.rc2456192732@nixpkgs.nixlore.dev>
References: <452306@nixpkgs.nixlore.dev> <452306.rc2456192732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452306#discussion_r2461767694
X-GitHub-Login: picostove
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -819,6 +827,7 @@ stdenvNoCC.mkDerivation {
>            && !(cc.isROCm or false)
>            && !targetPlatform.isDarwin
>            && !targetPlatform.isAndroid
> +          && ((cc.langC or false) || (cc.langCC or false))

At least at the time I wrote it originally, that flag wasn't valid for flang.

Sorry for the late replies ;)
