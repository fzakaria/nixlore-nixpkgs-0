From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.sipsimple: fix build with gcc15; refactor and modernize
Date: Mon, 05 Jan 2026 17:22:43 +0000
Message-ID: <477157.rc2662254878@nixpkgs.nixlore.dev>
In-Reply-To: <477157.patch.1b6bf4b9aacc@nixpkgs.nixlore.dev>
References: <477157@nixpkgs.nixlore.dev> <477157.patch.1b6bf4b9aacc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477157#discussion_r2662254878
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -451,6 +451,7 @@ mapAliases {
>    sharkiqpy = throw "'sharkiqpy' has been renamed to/replaced by 'sharkiq'"; # Converted to throw 2025-10-29
>    shippai = throw "shippai has been removed because the upstream repository was archived in 2023"; # added 2025-07-09
>    sip_4 = throw "'sip_4' has been renamed to/replaced by 'sip4'"; # Converted to throw 2025-10-29
> +  sipsimple = python3-sipsimple; # added 2026-01-05

Can we have an eval warning so users are aware of the rename?
