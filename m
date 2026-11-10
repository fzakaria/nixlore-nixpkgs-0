From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vicinae: 0.29.2 -> 0.30.0
Date: Tue, 10 Nov 2026 16:52:12 +0000
Message-ID: <585536.rc4527816730@nixpkgs.nixlore.dev>
In-Reply-To: <585536.patch.109c92c77d85@nixpkgs.nixlore.dev>
References: <585536@nixpkgs.nixlore.dev> <585536.patch.109c92c77d85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585536#discussion_r4527816730
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vicinae/package.nix b/pkgs/by-name/vi/vicinae/package.nix
> @@ -47,22 +49,76 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      "INSTALL_NODE_MODULES" = "OFF";
> +      "USE_SYSTEM_CMARK_GFM" = "ON";
> +      "USE_SYSTEM_GLAZE" = "ON";
> +      "USE_SYSTEM_NUMEN" = "ON";
> +      "USE_SYSTEM_KF6" = "ON";
> +      "USE_SYSTEM_QT_KEYCHAIN" = "ON";
> +      "BUNDLE_SOULVER_CORE" = "OFF";
> +      "LOCAL_AI" = "ON";

as mentioned before, a opt out would be nice. (`lib.cmakeBool` would also be nice)
