From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tirith: init at 0.1.8
Date: Thu, 05 Feb 2026 13:31:31 +0000
Message-ID: <486700.rc2769189154@nixpkgs.nixlore.dev>
In-Reply-To: <486700.rc2767365102@nixpkgs.nixlore.dev>
References: <486700@nixpkgs.nixlore.dev> <486700.rc2767365102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486700#discussion_r2769189154
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tirith/package.nix b/pkgs/by-name/ti/tirith/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  cargoHash = "sha256-ic/3a+8AMV4tfoV1fkrMvIBQBsDODhsmotJE81gtx60=";
> +
> +  cargoBuildFlags = [
> +    "-p"
> +    "tirith"
> +  ];
> +
> +  buildInputs = lib.optionals stdenv.isDarwin [ apple-sdk ];

I removed the buildInputs, it works fine indeed. Let me know if there is an issue
