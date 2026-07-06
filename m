From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.versatile_thermostat: 9.3.3 -> 10.0.2
Date: Mon, 06 Jul 2026 05:03:26 +0000
Message-ID: <538043.rc3526521387@nixpkgs.nixlore.dev>
In-Reply-To: <538043.rc3523944179@nixpkgs.nixlore.dev>
References: <538043@nixpkgs.nixlore.dev> <538043.rc3523944179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538043#discussion_r3526521387
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/python-modules/vtherm-api/default.nix b/pkgs/servers/home-assistant/python-modules/vtherm-api/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  pythonImportsCheck = [ "vtherm_api" ];
> +
> +  meta = {
> +    changelog = "https://github.com/jmcollin78/vtherm_api/releases/tag/${version}";
> +    description = "API for Versatile Thermostat Home Assistant integrations";
> +    homepage = "https://github.com/jmcollin78/vtherm_api";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ pwoelfel ];

Done: removed @PhilippWoelfel from the new package and set myself as maintainer.
