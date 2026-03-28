From: "FelixLusseau" <FelixLusseau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obsidian-headless: init at 0.0.3
Date: Sat, 28 Mar 2026 12:49:13 +0000
Message-ID: <495287.rc3004797444@nixpkgs.nixlore.dev>
In-Reply-To: <495287.patch.fc5d462b182c@nixpkgs.nixlore.dev>
References: <495287@nixpkgs.nixlore.dev> <495287.patch.fc5d462b182c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495287#discussion_r3004797444
X-GitHub-Login: FelixLusseau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/obsidian-headless/package.nix b/pkgs/by-name/ob/obsidian-headless/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  pnpm,
> +  pnpmConfigHook,
> +  stdenv,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "obsidian-headless";
> +  version = "0.0.3";

There are no releases nor tags on the `obsidian-headless` repo
