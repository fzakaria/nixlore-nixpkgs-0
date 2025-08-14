From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] igs-client: init at 0-unstable-2025-07-14
Date: Thu, 14 Aug 2025 00:44:24 +0000
Message-ID: <431563.rc2274943286@nixpkgs.nixlore.dev>
In-Reply-To: <431563.rc2266904830@nixpkgs.nixlore.dev>
References: <431563@nixpkgs.nixlore.dev> <431563.rc2266904830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431563#discussion_r2274943286
X-GitHub-Login: yzhou216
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

> Upstream added the license file, but I would appreciate it if you didn't ping upstream on my behalf on future PRs Mr. Acid Bong

I'm not sure what you mean by that.  All I see is @acid-bong commented on the upstream issue, and there wasn't even any link to this PR.  Am I missing something?  Even if he did ping upstream "on your behalf", why making it a big deal?  We are just working together voluntarily trying to get this merged.
