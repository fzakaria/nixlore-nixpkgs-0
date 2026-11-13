From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] athas: 0.7.2 -> 0.17.0
Date: Fri, 13 Nov 2026 18:51:01 +0000
Message-ID: <577692.rc4567306490@nixpkgs.nixlore.dev>
In-Reply-To: <577692.patch.e618572d3f28@nixpkgs.nixlore.dev>
References: <577692@nixpkgs.nixlore.dev> <577692.patch.e618572d3f28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577692#discussion_r4567306490
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/athas/package.nix b/pkgs/by-name/at/athas/package.nix
> @@ -1,160 +1,154 @@
> [...]
> +    openssl
> +    webkitgtk_4_1
> +  ];
> +
> +  env = {
> +    OPENSSL_NO_VENDOR = true;
> +  };
> +

Those are now set per default and should be commited IIRC
