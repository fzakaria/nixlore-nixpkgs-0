From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rkward: init at 0.8.3
Date: Sat, 25 Jul 2026 20:21:15 +0000
Message-ID: <544035.rc3650953255@nixpkgs.nixlore.dev>
In-Reply-To: <544035.patch.89865e0e3111@nixpkgs.nixlore.dev>
References: <544035@nixpkgs.nixlore.dev> <544035.patch.89865e0e3111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544035#discussion_r3650953255
X-GitHub-Login: coolcuber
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

Genuine question: Why all these licenses?  The [homepage](https://rkward.kde.org/) says:
>You are free to use, modify, and distribute RKWard under the terms of the [GNU General Public Licence](http://www.gnu.org/licenses/old-licenses/gpl-2.0.html) Version 2 or later. A copy of this license should be included in all downloads.
