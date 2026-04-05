From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.polaris-mqtt: update source hash
Date: Sun, 05 Apr 2026 12:36:24 +0000
Message-ID: <506899.c4188825895@nixpkgs.nixlore.dev>
In-Reply-To: <506899@nixpkgs.nixlore.dev>
References: <506899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506899#issuecomment-4188825895
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
diff --color -r /nix/store/v2ijpgm7zh2ddh7l7qxlzf9l0ijvfgk5-source/custom_components/polaris/config_flow.py /nix/store/b7468mkmgnjn8ln9vpahlyil5gq7b9pj-source/custom_components/polaris/config_flow.py
239c239
<         if int(device_type) not in POLARIS_DEVICE or int(device_type) == 0:
---
>         if int(device_type) not in POLARIS_DEVICE:
diff --color -r /nix/store/v2ijpgm7zh2ddh7l7qxlzf9l0ijvfgk5-source/README.md /nix/store/b7468mkmgnjn8ln9vpahlyil5gq7b9pj-source/README.md
82,83c82
<     "Мой рецепт 2": {"mode": 2, "time": 1300, "temperature": 105},
<     "Мой рецепт 3": [{"mode": 1, "time": 1200, "temperature": 115},{"mode": 2, "time": 1300, "temperature": 105}]
---
>     "Мой рецепт 2": {"mode": 2, "time": 1300, "temperature": 105}
461c460
< |821|Zanussi Moderno DC/Electrolux Loft DC|air-conditioner|✔️ WiFi| |![all](https://images.cdn.rusklimat.ru/f/7e/a2a32-9cba-452e-b8ad-0ca146ef34d5/60.webp)
---
> |821|Zanussi Moderno DC/Electrolux Loft DC|air-conditioner|❌ WiFi| |![all](https://images.cdn.rusklimat.ru/f/7e/a2a32-9cba-452e-b8ad-0ca146ef34d5/60.webp)
464c463
< |851|Zanussi Massimo Solar 2023|air-conditioner|✔️ WiFi| |![all](https://images.cdn.rusklimat.ru/9/5f/0f996-7c0b-4347-8b66-837ce254bf8b/60.webp)
---
> |851|Zanussi Massimo Solar 2023|air-conditioner|❌ WiFi| |![all](https://images.cdn.rusklimat.ru/9/5f/0f996-7c0b-4347-8b66-837ce254bf8b/60.webp)
469c468
< |868|Electrolux Loft DC/Ballu Platinum Black DC|air-conditioner|✔️ WiFi| |![all](https://images.cdn.rusklimat.ru/8/3d/084c3-decd-4af1-bb0c-479c20bd5965/60.webp)
---
> |868|Electrolux Loft DC/Ballu Platinum Black DC|air-conditioner|❌ WiFi| |![all](https://images.cdn.rusklimat.ru/8/3d/084c3-decd-4af1-bb0c-479c20bd5965/60.webp)
480c479
< |807|Zanussi Artendo WiFi/ Azurro PRO WiFi|boiler|✔️ WiFi| |![all](https://images.cdn.rusklimat.ru/3/5e/5aa2e-de87-4ab6-9d55-da7ce2b2f07d/60.webp)
---
> |807|Zanussi Artendo WiFi/ Azurro PRO WiFi|boiler|❌ WiFi| |![all](https://images.cdn.rusklimat.ru/3/5e/5aa2e-de87-4ab6-9d55-da7ce2b2f07d/60.webp)
489c488
< |877|Royal Thermo Major Inverter/ Smalto Inverter|boiler|✔️ WiFi| |![all](https://images.cdn.rusklimat.ru/c/8d/27904-4db3-4bfb-92f5-fedfe051d5f2/60.webp)
---
> |877|Royal Thermo Major Inverter/ Smalto Inverter|boiler|❌ WiFi| |![all](https://images.cdn.rusklimat.ru/c/8d/27904-4db3-4bfb-92f5-fedfe051d5f2/60.webp)
537c536
< |829|Electrolux/Royal Thermo|thermostat|✔️ WiFi| |![all](https://images.cdn.rusklimat.ru/4/6d/834bb-ca32-45d4-9b00-2009e9035816/60.webp)
---
> |829|Electrolux/Royal Thermo|thermostat|❌ WiFi| |![all](https://images.cdn.rusklimat.ru/4/6d/834bb-ca32-45d4-9b00-2009e9035816/60.webp)
539c538
< |867|Electrolux/Royal Thermo|thermostat|✔️ WiFi| |![all](https://images.cdn.rusklimat.ru/1/37/4f271-8d3b-4e8e-a598-dfdfcfbacbbb/60.webp)
---
> |867|Electrolux/Royal Thermo|thermostat|❌ WiFi| |![all](https://images.cdn.rusklimat.ru/1/37/4f271-8d3b-4e8e-a598-dfdfcfbacbbb/60.webp)
```
