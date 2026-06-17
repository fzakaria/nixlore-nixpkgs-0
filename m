From: "CameronCandau" <CameronCandau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proton-drive-cli: init at 0.8.0
Date: Wed, 17 Jun 2026 23:52:41 +0000
Message-ID: <530138.rc3432133056@nixpkgs.nixlore.dev>
In-Reply-To: <530138.rc3423045627@nixpkgs.nixlore.dev>
References: <530138@nixpkgs.nixlore.dev> <530138.rc3423045627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530138#discussion_r3432133056
X-GitHub-Login: CameronCandau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-drive-cli/package.nix b/pkgs/by-name/pr/proton-drive-cli/package.nix
> @@ -0,0 +1,159 @@
> [...]
> +    util-linux.lib
> +    libgcrypt.lib
> +  ];
> +in
> +
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "proton-drive-cli";
> +  version = "0.4.2";

Makes sense... and now I see they've created tag cli/v0.4.6, so I moved to that :)
