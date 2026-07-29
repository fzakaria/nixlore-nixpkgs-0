From: "luc65r" <luc65r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] frama-c: 32.1 -> 33.0
Date: Wed, 29 Jul 2026 08:22:49 +0000
Message-ID: <546747.rc3672314439@nixpkgs.nixlore.dev>
In-Reply-To: <546747.rc3667737330@nixpkgs.nixlore.dev>
References: <546747@nixpkgs.nixlore.dev> <546747.rc3667737330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546747#discussion_r3672314439
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/frama-c/with-provers.nix b/pkgs/by-name/fr/frama-c/with-provers.nix
> @@ -0,0 +1,7 @@
> +provers:
> +
> +
> +stdenv.mkDerivation {
> +  pname = "${frama-c.pname}-with-provers";
> +
> +  in

You're right, I forgot to remove it
