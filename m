From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghasec: init at 0.15.0
Date: Wed, 13 May 2026 05:28:15 +0000
Message-ID: <515502.rc3231706843@nixpkgs.nixlore.dev>
In-Reply-To: <515502.patch.9e83b4761bd3@nixpkgs.nixlore.dev>
References: <515502@nixpkgs.nixlore.dev> <515502.patch.9e83b4761bd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515502#discussion_r3231706843
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghasec/package.nix b/pkgs/by-name/gh/ghasec/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  doInstallCheck = true;
> +  versionCheckProgramArg = "--version";
> +
> +  meta = {
> +    homepage = "https://github.com/koki-develop/ghasec/";
> +    description = "🫴 Catch security risks in your GitHub Actions workflows.";

Descriptions should not be phrased as an advertisement, but rather as a simple way to get an idea of what a package can be used for. You would know better than me, but maybe one for this package could be "Security-focused linter for Github Actions workflows"?
