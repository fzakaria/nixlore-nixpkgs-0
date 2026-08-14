From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] localsend-cli: init at 1.19.0
Date: Fri, 14 Aug 2026 21:32:09 +0000
Message-ID: <552646.rc3787292419@nixpkgs.nixlore.dev>
In-Reply-To: <552646.patch.4e47c294540f@nixpkgs.nixlore.dev>
References: <552646@nixpkgs.nixlore.dev> <552646.patch.4e47c294540f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552646#discussion_r3787292419
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/localsend-cli/package.nix b/pkgs/by-name/lo/localsend-cli/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  cargoBuildFlags = [
> +    "--package"
> +    "localsend-cli"
> +  ];
> +
> +  # Error loading CA root certificate: failed to read PEM from file: \
> +  # No such file or directory (os error 2) at '/no-cert-file.crt'
> +  doCheck = false;

Can disabling a specific test fix this or does it happen in most of them?
