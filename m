From: "radwire" <radwire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] angular-cli: init at 22.2.3
Date: Tue, 20 Oct 2026 23:34:58 +0000
Message-ID: <574067.rc4331461101@nixpkgs.nixlore.dev>
In-Reply-To: <574067.rc4330967072@nixpkgs.nixlore.dev>
References: <574067@nixpkgs.nixlore.dev> <574067.rc4330967072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574067#discussion_r4331461101
X-GitHub-Login: radwire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/angular-cli/package.nix b/pkgs/by-name/an/angular-cli/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  nix-update-script,
> +  versionCheckHook,
> +}:
> +buildNpmPackage (finalAttrs: {
> +  __structuredAttrs = true;
> +
> +  pname = "angular-cli";
> +  version = "22.2.2";

i just updated it, tho i am wondering.. i remember nixpkgs having a bot that updates a package, could that bot update angular-cli automatically whenever there is a new version?
