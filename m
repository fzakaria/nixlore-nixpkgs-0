From: "kevinastone" <kevinastone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sofka: init at 0.43.0
Date: Sun, 15 Nov 2026 21:33:51 +0000
Message-ID: <588717.rc4580331851@nixpkgs.nixlore.dev>
In-Reply-To: <588717.rc4580188978@nixpkgs.nixlore.dev>
References: <588717@nixpkgs.nixlore.dev> <588717.rc4580188978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588717#discussion_r4580331851
X-GitHub-Login: kevinastone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sofka/package.nix b/pkgs/by-name/so/sofka/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +
> +  nativeCheckInputs = [
> +    cacert
> +  ];
> +
> +  preCheck = ''
> +    export SSL_CERT_FILE="${cacert}/etc/ssl/certs/ca-bundle.crt"
> +  '';

Thanks! fixed...
