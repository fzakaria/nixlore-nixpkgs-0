From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codexbar-cli: init at 0.31.0
Date: Mon, 01 Jun 2026 21:45:21 +0000
Message-ID: <525686.rc3337358525@nixpkgs.nixlore.dev>
In-Reply-To: <525686.rc3337343821@nixpkgs.nixlore.dev>
References: <525686@nixpkgs.nixlore.dev> <525686.rc3337343821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525686#discussion_r3337358525
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codexbar-cli/package.nix b/pkgs/by-name/co/codexbar-cli/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  doInstallCheck = true;
> +
> +  passthru = {
> +    sources = lib.mapAttrs (
> +      system: suffix:
> +      fetchurl {
> +        url = "https://github.com/steipete/CodexBar/releases/download/v${finalAttrs.version}/CodexBarCLI-v${finalAttrs.version}-${suffix}.tar.gz";

Like swift 6?  https://github.com/NixOS/nixpkgs/issues/343210
