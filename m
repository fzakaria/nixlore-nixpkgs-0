From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.aioquic_1_2: move to proper package; mitmproxy: use aioquic_1_2 properly
Date: Mon, 16 Nov 2026 14:08:38 +0000
Message-ID: <588368.rc4586766839@nixpkgs.nixlore.dev>
In-Reply-To: <588368.rc4580709756@nixpkgs.nixlore.dev>
References: <588368@nixpkgs.nixlore.dev> <588368.rc4580709756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588368#discussion_r4586766839
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mitmproxy/package.nix b/pkgs/by-name/mi/mitmproxy/package.nix
> @@ -0,0 +1,11 @@
> +{ python3 }:
> +
> +let
> +  python = python3.override {

Feel free to add one if you know where.
