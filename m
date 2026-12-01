From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pelican-wings: 1.0.0-rc.3 -> 1.0.0-rc.4 & pelican-panel: add option to enable plugins
Date: Tue, 01 Dec 2026 12:26:22 +0000
Message-ID: <596019.rc4754052365@nixpkgs.nixlore.dev>
In-Reply-To: <596019.patch.1578546ba8dd@nixpkgs.nixlore.dev>
References: <596019@nixpkgs.nixlore.dev> <596019.patch.1578546ba8dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596019#discussion_r4754052365
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pelican-panel.md b/nixos/modules/services/misc/pelican-panel.md
> @@ -7,6 +7,17 @@ Read the [official docs](https://pelican.dev/docs/panel/getting-started) before
>  
>  ::: {.note}
>  Pelican Panel plugins are currently not supported on NixOS.
> +
> +This is because while some plugins work out of the box, some require a manual panel restart, and others do not function at all.
> +ef you want to use them (regardless of the risk that they may break something) you can enable them by setting [](#opt-services.pelican-panel.package) to the following:

```suggestion
If you want to use them (regardless of the risk that they may break something) you can enable them by setting [](#opt-services.pelican-panel.package) to the following:
```
typo:
