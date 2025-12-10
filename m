From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terragrunt-atlantis-config: init at 1.21.1
Date: Wed, 10 Dec 2025 11:46:57 +0000
Message-ID: <469229.rc2606346722@nixpkgs.nixlore.dev>
In-Reply-To: <469229.patch.83ffe6a48aa1@nixpkgs.nixlore.dev>
References: <469229@nixpkgs.nixlore.dev> <469229.patch.83ffe6a48aa1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469229#discussion_r2606346722
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/terragrunt-atlantis-config/package.nix b/pkgs/by-name/te/terragrunt-atlantis-config/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    versionCheckHook
> +  ];
> +
> +  versionCheckProgramArg = "version";
> +
> +  env.CGO_ENABLED = 0;
> +
> +  vendorHash = "sha256-brTFOsO2tgWlli1z0W0DGh7114iSlTMHlSZWoFmGdAs=";

Nitpick, but this is usually right after `src`
