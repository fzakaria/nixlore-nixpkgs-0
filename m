From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lazyrsync: init at 0.1.1
Date: Tue, 28 Jul 2026 15:26:08 +0000
Message-ID: <546429.rc3666865927@nixpkgs.nixlore.dev>
In-Reply-To: <546429.rc3662115326@nixpkgs.nixlore.dev>
References: <546429@nixpkgs.nixlore.dev> <546429.rc3662115326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546429#discussion_r3666865927
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lazyrsync/package.nix b/pkgs/by-name/la/lazyrsync/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  cargoHash = "sha256-/L6N08TFqwW6yeNFiIUtmz6SxdEuxa6SHMxDoZ4Myl8=";
> +
> +  nativeCheckInputs = [ rsync ];
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = "--version";

address this and I can merge.
