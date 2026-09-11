From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] COSMIC stable 1.8.0
Date: Fri, 11 Sep 2026 17:27:11 +0000
Message-ID: <562003.rc3991772759@nixpkgs.nixlore.dev>
In-Reply-To: <562003.patch.880ae08cd92f@nixpkgs.nixlore.dev>
References: <562003@nixpkgs.nixlore.dev> <562003.patch.880ae08cd92f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562003#discussion_r3991772759
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
> @@ -357,3 +357,5 @@
>  
>  - The default of [`networking.firewall.checkReversePath`](#opt-networking.firewall.checkReversePath) changed to `"loose"` to align with upstream systemd.
>    If your environment requires strict reverse path filtering, you must now explicitly configure it with `networking.firewall.checkReversePath = "strict";`.
> +
> +- The COSMIC desktop module now enables by default `system76-power` and `system76-scheduler` following upstream recommended packages. The previous power managment service can be enabled back by setting `services.power-profiles-daemon.enable = true`.

This goes under the `Backward Incompatibilities` section, not `Other Notable Changes`.
