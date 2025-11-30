From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cockpit: add plugin system; cockpit-zfs: init at 1.2.12-2
Date: Sun, 30 Nov 2025 20:41:24 +0000
Message-ID: <465963.rc2574804240@nixpkgs.nixlore.dev>
In-Reply-To: <465963.patch.37c2fd709729@nixpkgs.nixlore.dev>
References: <465963@nixpkgs.nixlore.dev> <465963.patch.37c2fd709729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465963#discussion_r2574804240
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cockpit-zfs/package.nix b/pkgs/by-name/co/cockpit-zfs/package.nix
> @@ -0,0 +1,167 @@
> [...]
> +
> +  meta = {
> +    description = "Cockpit plugin for ZFS management by 45Drives";
> +    homepage = "https://github.com/45Drives/cockpit-zfs";
> +    changelog = "https://github.com/45Drives/cockpit-zfs/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.gpl3Plus;
> +    platforms = lib.platforms.linux;
> +    maintainers = with lib.maintainers; [ eymeric ];

nit: only one maintainer, you can inline the with
