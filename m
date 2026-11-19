From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ov-cli: init at 0.5.3
Date: Thu, 19 Nov 2026 05:39:26 +0000
Message-ID: <584587.rc4624774600@nixpkgs.nixlore.dev>
In-Reply-To: <584587.rc4537854603@nixpkgs.nixlore.dev>
References: <584587@nixpkgs.nixlore.dev> <584587.rc4537854603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584587#discussion_r4624774600
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ov/ov-cli/package.nix b/pkgs/by-name/ov/ov-cli/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-Cw/TXG8NP3jdEXz5H2at+GyBAe8AckyypmIncPNpnSc=";
> +
> +  cargoBuildFlags = [
> +    "--package"
> +    "ov_cli"
> +  ];

`--path` is not a flag for `cargo build`
