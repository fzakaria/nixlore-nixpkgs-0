From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gophernicus: init at 3.1.1 with nixos module
Date: Mon, 10 Aug 2026 08:57:43 +0000
Message-ID: <443747.rc3748024266@nixpkgs.nixlore.dev>
In-Reply-To: <443747.rc3741655534@nixpkgs.nixlore.dev>
References: <443747@nixpkgs.nixlore.dev> <443747.rc3741655534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443747#discussion_r3748024266
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gophernicus/package.nix b/pkgs/by-name/go/gophernicus/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +  __structuredAttrs = true;
> +
> +  installTargets = [
> +    "install"
> +  ]
> +  ++ lib.optionals systemdSupport [
> +    "install-systemd"
> +  ];

Okay, I think the `-h` flags should be gone everywhere now. Could you check that launchd behaves as expected?
