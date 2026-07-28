From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spelling-bee: init at 0.1.5
Date: Tue, 28 Jul 2026 09:08:06 +0000
Message-ID: <520874.rc3664229017@nixpkgs.nixlore.dev>
In-Reply-To: <520874.patch.1f77415f719d@nixpkgs.nixlore.dev>
References: <520874@nixpkgs.nixlore.dev> <520874.patch.1f77415f719d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520874#discussion_r3664229017
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spelling-bee/package.nix b/pkgs/by-name/sp/spelling-bee/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +  nix-update-script,
> +  pkg-config,
> +  wrapGAppsHook4,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "spelling-bee";
> +  version = "0.1.5";

0.1.6 has been released
