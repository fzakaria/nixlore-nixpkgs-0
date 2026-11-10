From: "FKouhai" <FKouhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.oci: 2.165.1 -> 2.190.0
Date: Tue, 10 Nov 2026 19:42:10 +0000
Message-ID: <583705.rc4529655412@nixpkgs.nixlore.dev>
In-Reply-To: <583705.rc4529570598@nixpkgs.nixlore.dev>
References: <583705@nixpkgs.nixlore.dev> <583705.rc4529570598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583705#discussion_r4529655412
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/oci/default.nix b/pkgs/development/python-modules/oci/default.nix
> @@ -1,42 +1,54 @@
> [...]
>      cryptography
> +    pyjwt
> +    python-pkcs11
>      pyopenssl
>      python-dateutil
>      pytz
> +    urllib3
> +

thanks, I totally skipped that, I just force pushed it :)
