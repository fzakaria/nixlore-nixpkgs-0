From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] frama-c: 32.1 -> 33.0
Date: Tue, 28 Jul 2026 17:18:51 +0000
Message-ID: <546747.rc3667737330@nixpkgs.nixlore.dev>
In-Reply-To: <546747@nixpkgs.nixlore.dev>
References: <546747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546747#discussion_r3667737330
X-GitHub-Login: vbgl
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

This new file should not be there, I think.
