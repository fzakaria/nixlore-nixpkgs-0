From: "0x57e11a" <0x57e11a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Mon, 30 Nov 2026 02:22:17 +0000
Message-ID: <552103.rc4734391073@nixpkgs.nixlore.dev>
In-Reply-To: <552103.rc4674959579@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev> <552103.rc4674959579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#discussion_r4734391073
X-GitHub-Login: 0x57e11a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/stalwart/1.0/stalwart-config.nix b/nixos/tests/stalwart/1.0/stalwart-config.nix
> @@ -0,0 +1,114 @@
> [...]
> +
> +  services.stalwart =
> +    let
> +      variant = type: value: { "@type" = type; } // value;
> +    in
> +    {
> +      enable = true;
> +      package = pkgs.stalwart_1_0;

sounds good! going with stalwart_1 is good anyways because (hopefully) now that we're at 1.0, we will have semver with no breaking changes within the major version named package
