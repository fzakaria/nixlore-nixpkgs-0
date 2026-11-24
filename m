From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Tue, 24 Nov 2026 02:57:47 +0000
Message-ID: <552103.rc4674959579@nixpkgs.nixlore.dev>
In-Reply-To: <552103.patch.08a36c119ac8@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev> <552103.patch.08a36c119ac8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#discussion_r4674959579
X-GitHub-Login: debtquity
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

very small change here, but going forward will be using `stalwart_1` since upstream is already on `1.2.0`
