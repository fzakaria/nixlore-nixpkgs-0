From: "vincentbernat" <vincentbernat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ttl: init at 0.13.0
Date: Thu, 22 Jan 2026 05:44:45 +0000
Message-ID: <481313.rc2715387873@nixpkgs.nixlore.dev>
In-Reply-To: <481313.rc2711867210@nixpkgs.nixlore.dev>
References: <481313@nixpkgs.nixlore.dev> <481313.rc2711867210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481313#discussion_r2715387873
X-GitHub-Login: vincentbernat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/ttl/package.nix b/pkgs/by-name/tt/ttl/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  installShellFiles,
> +  versionCheckHook,
> +  nix-update-script,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "ttl";
> +  version = "0.12.6";

Updated to 0.13.0 instead.
