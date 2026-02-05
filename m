From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citron-emu: init at version 0.12.25
Date: Thu, 05 Feb 2026 18:35:47 +0000
Message-ID: <482846.rc2770575113@nixpkgs.nixlore.dev>
In-Reply-To: <482846.patch.0422085da960@nixpkgs.nixlore.dev>
References: <482846@nixpkgs.nixlore.dev> <482846.patch.0422085da960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482846#discussion_r2770575113
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/citron-emu/package.nix b/pkgs/by-name/ci/citron-emu/package.nix
> @@ -0,0 +1,197 @@
> [...]
> +    (lib.cmakeBool "CITRON_CHECK_SUBMODULES" false)
> +    (lib.cmakeBool "CITRON_USE_QT_WEB_ENGINE" true)
> +    (lib.cmakeBool "CITRON_USE_QT_MULTIMEDIA" true)
> +    (lib.cmakeBool "USE_DISCORD_PRESENCE" withDiscordPresence)
> +    (lib.cmakeBool "CITRON_ENABLE_COMPATIBILITY_REPORTING" false)
> +    (lib.cmakeBool "CITRON_USE_AUTO_UPDATER" false)
> +    (lib.cmakeFeature "TITLE_BAR_FORMAT_IDLE" "${finalAttrs.pname} | ${finalAttrs.version} (nixpkgs) {}")
> +    (lib.cmakeFeature "TITLE_BAR_FORMAT_RUNNING" "${finalAttrs.pname} | ${finalAttrs.version} (nixpkgs) | {}")

just a sanity check: is the `| ` difference between these two intended?
