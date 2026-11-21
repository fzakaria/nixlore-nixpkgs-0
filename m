From: "prophetofxenu" <prophetofxenu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fluentd: add environmentFile option
Date: Sat, 21 Nov 2026 00:54:42 +0000
Message-ID: <575059.rc4649452257@nixpkgs.nixlore.dev>
In-Reply-To: <575059.rc4646694303@nixpkgs.nixlore.dev>
References: <575059@nixpkgs.nixlore.dev> <575059.rc4646694303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575059#discussion_r4649452257
X-GitHub-Login: prophetofxenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/fluentd.nix b/nixos/modules/services/logging/fluentd.nix
> @@ -33,6 +33,16 @@ in
>            there available in your config.
>          '';
>        };
> +
> +      envFilePath = lib.mkOption {

Fixed. Thank you for reviewing!
