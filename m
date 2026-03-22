From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-switch-cli: init at 5.0.1
Date: Sun, 22 Mar 2026 04:03:53 +0000
Message-ID: <500302.rc2970847731@nixpkgs.nixlore.dev>
In-Reply-To: <500302.rc2966040256@nixpkgs.nixlore.dev>
References: <500302@nixpkgs.nixlore.dev> <500302.rc2966040256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500302#discussion_r2970847731
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cc/cc-switch-cli/package.nix b/pkgs/by-name/cc/cc-switch-cli/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "cc-switch-cli";
> +  version = "5.0.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "SaladDay";
> +    repo = "cc-switch-cli";
> +    rev = "v${finalAttrs.version}";

Good catch! Thank you!
