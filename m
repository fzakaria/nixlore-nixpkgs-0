From: "PhiliPdB" <PhiliPdB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proton-drive-cli: init at 0.8.0
Date: Thu, 18 Jun 2026 18:44:12 +0000
Message-ID: <530138.rc3438154731@nixpkgs.nixlore.dev>
In-Reply-To: <530138.rc3423045627@nixpkgs.nixlore.dev>
References: <530138@nixpkgs.nixlore.dev> <530138.rc3423045627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530138#discussion_r3438154731
X-GitHub-Login: PhiliPdB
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

Then the PR title can also be updated :)
