From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] socalabs-mverb: init at 0-unstable-2025-08-08
Date: Thu, 21 May 2026 01:36:56 +0000
Message-ID: <462464.rc3278111919@nixpkgs.nixlore.dev>
In-Reply-To: <462464.patch.a372dbeeb1f4@nixpkgs.nixlore.dev>
References: <462464@nixpkgs.nixlore.dev> <462464.patch.a372dbeeb1f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462464#discussion_r3278111919
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/socalabs-mverb/package.nix b/pkgs/by-name/so/socalabs-mverb/package.nix
> @@ -0,0 +1,143 @@
> [...]
> +    (lib.optionalString buildVST3 "VST3")
> +    (lib.optionalString buildLV2 "LV2")
> +  ];
> +in
> +
> +stdenv.mkDerivation {
> +  pname = "socalabs-mverb";
> +  version = "0-unstable-2025-08-08";

could you bump to tagged version https://github.com/FigBug/mverb/releases/tag/v1.1.5 (or unstable based on tagged)?
