From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant-custom-components.heatmiserneo: init at 3.2.2
Date: Wed, 25 Mar 2026 18:28:43 +0000
Message-ID: <440662.rc2990202183@nixpkgs.nixlore.dev>
In-Reply-To: <440662.patch.2a89744178bb@nixpkgs.nixlore.dev>
References: <440662@nixpkgs.nixlore.dev> <440662.patch.2a89744178bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440662#discussion_r2990202183
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/heatmiserneo/package.nix b/pkgs/servers/home-assistant/custom-components/heatmiserneo/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  dependencies = [
> +    neohubapi
> +  ];
> +
> +  meta = {
> +    changelog = "https://github.com/MindrustUK/Heatmiser-for-home-assistant/releases/tag/v${version}/docs/changelog.md";
> +    description = "An integration for Home Assistant to add support for Heatmiser's Neo-Hub and 'Neo' range of products.";

```suggestion
    description = "Integration for Home Assistant to add support for Heatmiser's Neo-Hub and 'Neo' range of products";
```
