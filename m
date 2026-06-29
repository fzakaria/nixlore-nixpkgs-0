From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grok-build: init at 0.1.210
Date: Mon, 29 Jun 2026 11:23:23 +0000
Message-ID: <536087.rc3491299171@nixpkgs.nixlore.dev>
In-Reply-To: <536087.patch.a7279f9f3041@nixpkgs.nixlore.dev>
References: <536087@nixpkgs.nixlore.dev> <536087.patch.a7279f9f3041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536087#discussion_r3491299171
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grok-build/package.nix b/pkgs/by-name/gr/grok-build/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +  fetchurl,
> +  autoPatchelfHook,
> +  installShellFiles,
> +  versionCheckHook,
> +}:
> +
> +let
> +  version = "0.1.210"; # = contents of .../cli/stable

The latest version seems to be 0.2.52 (https://x.ai/build/changelog), consider updating.
