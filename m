From: "AiyionPrime" <AiyionPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zscaler-cacert: init at 2025-02-02
Date: Tue, 23 Dec 2025 17:03:41 +0000
Message-ID: <468122.rc2643801981@nixpkgs.nixlore.dev>
In-Reply-To: <468122.rc2643479694@nixpkgs.nixlore.dev>
References: <468122@nixpkgs.nixlore.dev> <468122.rc2643479694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468122#discussion_r2643801981
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zs/zscaler-cacert/package.nix b/pkgs/by-name/zs/zscaler-cacert/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  installPhase = ''
> +    install -Dm644 $src $out/etc/ssl/certs/zscaler-ca.crt
> +  '';
> +
> +  meta = {
> +    description = "ZScaler Root CA certificate";
> +    homepage = "https://keyserver.dhl.com/certificates";
> +    license = lib.licenses.cc0;

resolved in b976ef503f345b8dd042b6b2dae1ad39f0a79ca0
