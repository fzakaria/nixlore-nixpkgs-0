From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discordo: fix license
Date: Wed, 19 Nov 2025 09:27:53 +0000
Message-ID: <462958.rc2541219126@nixpkgs.nixlore.dev>
In-Reply-To: <462958.rc2540233328@nixpkgs.nixlore.dev>
References: <462958@nixpkgs.nixlore.dev> <462958.rc2540233328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462958#discussion_r2541219126
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/discordo/package.nix b/pkgs/by-name/di/discordo/package.nix
> @@ -50,7 +50,7 @@ buildGoModule (finalAttrs: {
>    meta = {
>      description = "Lightweight, secure, and feature-rich Discord terminal client";
>      homepage = "https://github.com/ayn2op/discordo";
> -    license = lib.licenses.mit;
> +    license = lib.licenses.gpl3Plus;

`gpl3Plus` means `GPL-3.0-or-later`, which is often phrased as "This program is licensed under the GNU General Public License version 3 or any later version." In contrast, `gpl3Only` is `GPL-3.0-only`. Here the author includes the license file without explaining or labeling it, so in principle it should be treated as only. But that might not be the author's intention, so you might as well ask.

See https://www.gnu.org/licenses/gpl-faq.en.html#VersionThreeOrLater
