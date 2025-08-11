From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sasl-xoauth2: init at 0.27
Date: Mon, 11 Aug 2025 14:52:03 +0000
Message-ID: <432579.rc2267030915@nixpkgs.nixlore.dev>
In-Reply-To: <432579.patch.4bf1d7340cda@nixpkgs.nixlore.dev>
References: <432579@nixpkgs.nixlore.dev> <432579.patch.4bf1d7340cda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432579#discussion_r2267030915
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sasl-xoauth2/package.nix b/pkgs/by-name/sa/sasl-xoauth2/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +      argparse-manpage
> +      msal
> +    ]
> +  );
> +in
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "sasl-xoauth2";
> +  version = "0.25";

Bump to [0.27](https://github.com/tarickb/sasl-xoauth2/releases/tag/release-0.27)
