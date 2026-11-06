From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.poise: init at 0.196.2
Date: Fri, 06 Nov 2026 14:08:21 +0000
Message-ID: <582909.rc4493274107@nixpkgs.nixlore.dev>
In-Reply-To: <582909.patch.6a059255d4de@nixpkgs.nixlore.dev>
References: <582909@nixpkgs.nixlore.dev> <582909.patch.6a059255d4de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582909#discussion_r4493274107
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/poise/package.nix b/pkgs/servers/home-assistant/custom-components/poise/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    repo = "poise-thermostat";
> +    tag = "v${version}";
> +    hash = "sha256-DTHuUDxcbiKEbYlJYuy3+C/b5JHaLTaDXcb/Fwxo7F8=";
> +  };
> +
> +  # The suite errors in fixture setup with the pytest packaged here
> +  # (`assert not self._finalizers` in `FixtureDef.execute`), so it is not run.
> +  doCheck = false;

Can you try the pytest9_0CheckHook or pytest8_3CheckHook hook?
