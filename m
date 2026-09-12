From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vikunja-desktop: fix desktop file and actually install it
Date: Sat, 12 Sep 2026 15:50:54 +0000
Message-ID: <560054.rc3996733844@nixpkgs.nixlore.dev>
In-Reply-To: <560054.rc3993470357@nixpkgs.nixlore.dev>
References: <560054@nixpkgs.nixlore.dev> <560054.rc3993470357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560054#discussion_r3996733844
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vikunja-desktop/package.nix b/pkgs/by-name/vi/vikunja-desktop/package.nix
> @@ -124,18 +126,24 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +        "ProjectManagement"
> +        "Office"
> +      ];
> +      mimeTypes = [
> +        "x-scheme-handler/vikunja-desktop"
> +      ];
> +    })
> +  ];

see above, I think it should be quite sufficient to only gate the setup hook behind the condition
