From: "ipsavitsky" <ipsavitsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] helium: init at 0.5.7
Date: Fri, 17 Oct 2025 08:44:23 +0000
Message-ID: <450560.rc2438887361@nixpkgs.nixlore.dev>
In-Reply-To: <450560.patch.852336a2d81c@nixpkgs.nixlore.dev>
References: <450560@nixpkgs.nixlore.dev> <450560.patch.852336a2d81c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450560#discussion_r2438887361
X-GitHub-Login: ipsavitsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/variants/helium/default.nix b/pkgs/applications/networking/browsers/chromium/variants/helium/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  # TODO: Should be removed after https://github.com/imputnet/helium/pull/234 is merged.
> +  patches = [
> +    (fetchpatch {
> +      url = "https://patch-diff.githubusercontent.com/raw/imputnet/helium/pull/234.patch";
> +      hash = "sha256-RW31RJWR//D8VBKmDxyeejDAd2JY3rzmLotqcmpijYc=";
> +    })
> +  ];

https://github.com/imputnet/helium/pull/234 has been merged
