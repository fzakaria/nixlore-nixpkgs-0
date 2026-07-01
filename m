From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] any-listen: init at 0.7.1
Date: Wed, 01 Jul 2026 10:08:46 +0000
Message-ID: <529016.rc3504998099@nixpkgs.nixlore.dev>
In-Reply-To: <529016.patch.675004e1d78b@nixpkgs.nixlore.dev>
References: <529016@nixpkgs.nixlore.dev> <529016.patch.675004e1d78b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529016#discussion_r3504998099
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ay/any-listen/package.nix b/pkgs/by-name/ay/any-listen/package.nix
> @@ -0,0 +1,158 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Cross-platform private music playback service";
> +    homepage = "https://github.com/any-listen/any-listen-desktop";
> +    changelog = "https://github.com/any-listen/any-listen-desktop/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.unfreeRedistributable;

The license looks more like AGPLv3: https://github.com/any-listen/any-listen/blob/d66945c2b41d2659b3da579a7fb14c85b1efd39a/LICENSE#L2-L4

Though they did not understand the license, it seems.

> This software is licensed under the Affero General Public License (AGPL)
 with additional terms that prohibit any commercial use. See LICENSE for
 full details.

Section 7 of the license states explicitly:

> If the Program as you
received it, or any part of it, contains a notice stating that it is
governed by this License along with a term that is a further
restriction, you may remove that term.
