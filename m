From: "HHR2020" <HHR2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {linyaps-box, linyaps}: init
Date: Fri, 19 Sep 2025 12:51:22 +0000
Message-ID: <442883.rc2362785943@nixpkgs.nixlore.dev>
In-Reply-To: <442883.patch.cb2ef2c936fc@nixpkgs.nixlore.dev>
References: <442883@nixpkgs.nixlore.dev> <442883.patch.cb2ef2c936fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442883#discussion_r2362785943
X-GitHub-Login: HHR2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linyaps/package.nix b/pkgs/by-name/li/linyaps/package.nix
> @@ -0,0 +1,144 @@
> [...]
> +  gnutar,
> +  glib,
> +  shared-mime-info,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "linyaps";
> +  version = "1.9.10";

1.9.12 is out, which is going to be release 1.10
