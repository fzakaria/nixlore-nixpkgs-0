From: "aliheidary1381" <aliheidary1381@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rkward: init at 0.8.3
Date: Sun, 26 Jul 2026 01:39:13 +0000
Message-ID: <544035.rc3651455623@nixpkgs.nixlore.dev>
In-Reply-To: <544035.rc3650953255@nixpkgs.nixlore.dev>
References: <544035@nixpkgs.nixlore.dev> <544035.rc3650953255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544035#discussion_r3651455623
X-GitHub-Login: aliheidary1381
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rk/rkward/package.nix b/pkgs/by-name/rk/rkward/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +    homepage = "https://rkward.kde.org/";
> +    license = with lib.licenses; [
> +      gpl2Plus
> +      lgpl21Plus
> +      mit
> +      bsd3
> +      cc0
> +      fdl12Only

I copied all that from [the source code](https://invent.kde.org/education/rkward/-/tree/master/LICENSES?ref_type=heads).
