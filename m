From: "Golbinex" <Golbinex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.miheater: init at 2.1.2
Date: Sat, 19 Sep 2026 11:24:37 +0000
Message-ID: <564701.rc4053060757@nixpkgs.nixlore.dev>
In-Reply-To: <564701.rc4050427885@nixpkgs.nixlore.dev>
References: <564701@nixpkgs.nixlore.dev> <564701.rc4050427885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564701#discussion_r4053060757
X-GitHub-Login: Golbinex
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

Done
