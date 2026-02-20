From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] g3proxy: fix cargo build flags to restore g3proxy tools
Date: Fri, 20 Feb 2026 11:50:50 +0000
Message-ID: <470861.rc2832840118@nixpkgs.nixlore.dev>
In-Reply-To: <470861.rc2619197209@nixpkgs.nixlore.dev>
References: <470861@nixpkgs.nixlore.dev> <470861.rc2619197209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470861#discussion_r2832840118
X-GitHub-Login: RaitoBezarius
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

Yep.
