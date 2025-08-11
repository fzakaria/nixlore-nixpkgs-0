From: "dvn0" <dvn0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] igs-client: init at 0-unstable-2025-07-14
Date: Mon, 11 Aug 2025 14:34:35 +0000
Message-ID: <431563.rc2266979768@nixpkgs.nixlore.dev>
In-Reply-To: <431563.rc2266904830@nixpkgs.nixlore.dev>
References: <431563@nixpkgs.nixlore.dev> <431563.rc2266904830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431563#discussion_r2266979768
X-GitHub-Login: dvn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ig/igs-client/package.nix b/pkgs/by-name/ig/igs-client/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "IGS Pandanet Go Client GUI";
> +    homepage = "https://github.com/maksimKorzh/igs-client";
> +    license = lib.licenses.wtfpl; # See https://github.com/maksimKorzh/igs-client/issues/1#issuecomment-3166941873

Why not wait until it has a license notice [in each file](https://www.gnu.org/licenses/gpl-faq.en.html#NoticeInSourceFile)?
