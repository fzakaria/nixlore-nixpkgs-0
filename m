From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xla: init at unstable-2025-01-21
Date: Sat, 14 Feb 2026 00:42:30 +0000
Message-ID: <483141.rc2806697912@nixpkgs.nixlore.dev>
In-Reply-To: <483141.rc2805264928@nixpkgs.nixlore.dev>
References: <483141@nixpkgs.nixlore.dev> <483141.rc2805264928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483141#discussion_r2806697912
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xl/xla/package.nix b/pkgs/by-name/xl/xla/package.nix
> @@ -0,0 +1,194 @@
> [...]
> +    "png"
> +    "snappy"
> +    "zlib"
> +  ];
> +in
> +(buildBazelPackage.override { stdenv = clangStdenv; }) {
> +  pname = "xla";
> +  inherit version;

good point, done in https://github.com/NixOS/nixpkgs/pull/483141/commits/a08c87fa5ab5!
