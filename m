From: "nettika-cat" <nettika-cat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] empserver: init at 4.4.1
Date: Mon, 03 Aug 2026 02:24:44 +0000
Message-ID: <546097.rc3700984488@nixpkgs.nixlore.dev>
In-Reply-To: <546097.patch.b56c43e431c1@nixpkgs.nixlore.dev>
References: <546097@nixpkgs.nixlore.dev> <546097.patch.b56c43e431c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546097#discussion_r3700984488
X-GitHub-Login: nettika-cat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/empserver/package.nix b/pkgs/by-name/em/empserver/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +    ./bootstrap
> +  '';
> +
> +  doCheck = true;
> +
> +  meta = {
> +    description = "Multi-player, client/server Internet based war game";
> +    homepage = "https://www.wolfpackempire.com/";

The `https:` website is broken. Consider switching this to `http:` until that is fixed.
