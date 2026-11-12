From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netbootxyz-efi: 2.0.88 -> 3.0.0
Date: Thu, 12 Nov 2026 18:17:41 +0000
Message-ID: <498065.rc4554503028@nixpkgs.nixlore.dev>
In-Reply-To: <498065.patch.7e2d700a4d67@nixpkgs.nixlore.dev>
References: <498065@nixpkgs.nixlore.dev> <498065.patch.7e2d700a4d67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498065#discussion_r4554503028
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
> @@ -226,6 +226,8 @@
>  
>  - `services.taskchampion-sync-server` module have been added an option `services.taskchampion-sync-server.dynamicUser` to use systemd's DynamicUser feature. This is enabled by default when stateVersion is at least 26.05, and disabled otherwise. If you need this feature, you need to set `services.taskchampion-sync-server.dynamicUser` to `true` and migrate `/var/lib/taskchampion-sync-server` to `/var/lib/private/taskchampion-sync-server`.
>  
> +- `netbootxyz-efi` has been updated from `2.0.88` to `3.0.0`. Version `3.0.0` includes breaking changes. For more information read the [release notes for 3.0.0](https://github.com/netbootxyz/netboot.xyz/releases/tag/3.0.0).

Please move this to 26.11 or maybe even already 27.05
