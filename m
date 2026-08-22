From: "3w36zj6" <3w36zj6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shiroa: init at 0.3.0
Date: Sat, 22 Aug 2026 09:33:09 +0000
Message-ID: <553373.rc3835721856@nixpkgs.nixlore.dev>
In-Reply-To: <553373.rc3798226448@nixpkgs.nixlore.dev>
References: <553373@nixpkgs.nixlore.dev> <553373.rc3798226448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553373#discussion_r3835721856
X-GitHub-Login: 3w36zj6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shiroa/package.nix b/pkgs/by-name/sh/shiroa/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +      cc0
> +      cc-by-40
> +      gfl
> +      mit
> +      mpl20
> +      ofl
> +      ufl
> +    ];

Thanks for confirming. The assets and theme files are embedded in the shiroa binary and distributed as part of the same package, so I've kept the per-component license list. To make the licensing of some less obvious bundled components explicit, I added the missing BSD 3-Clause and Bitstream Vera entries and included the relevant license and notice files under `$out/share/licenses/shiroa`.
