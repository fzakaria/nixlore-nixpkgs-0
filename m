From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.thewatchman: init at 0.7.0-beta.1
Date: Tue, 09 Dec 2025 22:55:49 +0000
Message-ID: <469133.rc2604630748@nixpkgs.nixlore.dev>
In-Reply-To: <469133.rc2600648904@nixpkgs.nixlore.dev>
References: <469133@nixpkgs.nixlore.dev> <469133.rc2600648904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469133#discussion_r2604630748
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/thewatchman/package.nix b/pkgs/servers/home-assistant/custom-components/thewatchman/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  fetchFromGitHub,
> +  prettytable,
> +  pytest-homeassistant-custom-component,
> +  pytestCheckHook,
> +}:
> +
> +buildHomeAssistantComponent rec {
> +  owner = "Watchman";

Sadly this is what is written in the manifest.json

https://github.com/dummylabs/thewatchman/blob/main/custom_components/watchman/manifest.json#L2-L3
