From: "Peronia" <Peronia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: home-assistant: customLovelaceModules always get in the `configuration.yaml`, even if the lovelace mode is storage
Date: Fri, 06 Nov 2026 07:26:07 +0000
Message-ID: <482219.c6679610773@nixpkgs.nixlore.dev>
In-Reply-To: <482219@nixpkgs.nixlore.dev>
References: <482219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482219#issuecomment-6679610773
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a while this stopped working and I modyfied my setup with the cards. Now I don't use `services.home-assistant.lovelace.resources = lib.mkForce null;` and `patchLovelaceResources` anymore, but still have the custom card better-thermostat-ui-card. It now just works, I don't know why this not works earlier.
