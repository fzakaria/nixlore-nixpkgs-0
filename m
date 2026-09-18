From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.miheater: init at 2.1.2
Date: Fri, 18 Sep 2026 20:24:38 +0000
Message-ID: <564701.rc4050427885@nixpkgs.nixlore.dev>
In-Reply-To: <564701.patch.798d771dd71f@nixpkgs.nixlore.dev>
References: <564701@nixpkgs.nixlore.dev> <564701.patch.798d771dd71f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564701#discussion_r4050427885
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/miheater/package.nix b/pkgs/servers/home-assistant/custom-components/miheater/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "Home Assistant integration for MiHeaters";
> +    homepage = "https://github.com/ee02217/homeassistant-mi-heater";
> +    changelog = "https://github.com/ee02217/homeassistant-mi-heater/releases/tag/${version}";
> +    maintainers = with maintainers; [ baksa ];
> +  };

```suggestion
  meta = {
    description = "Home Assistant integration for MiHeaters";
    homepage = "https://github.com/ee02217/homeassistant-mi-heater";
    changelog = "https://github.com/ee02217/homeassistant-mi-heater/releases/tag/${version}";
    maintainers = with lib.maintainers;[ baksa ];
  };
```
