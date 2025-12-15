From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] g3proxy: fix cargo build flags to restore g3proxy tools
Date: Mon, 15 Dec 2025 12:25:06 +0000
Message-ID: <470861.rc2619197209@nixpkgs.nixlore.dev>
In-Reply-To: <470861.patch.7ec11bbe97e7@nixpkgs.nixlore.dev>
References: <470861@nixpkgs.nixlore.dev> <470861.patch.7ec11bbe97e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470861#discussion_r2619197209
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/g3/g3proxy/package.nix b/pkgs/by-name/g3/g3proxy/package.nix
> @@ -28,6 +28,20 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +    "g3mkcert"
> +    "-p"
> +    "g3fcgen"
> +    "-p"
> +    "g3iploc"
> +    "-p"
> +    "g3statsd"
>    ];

Is building all packages suitable for us?
