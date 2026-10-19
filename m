From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.xiaomi_miio_fan: init at 2026.8.0.0
Date: Mon, 19 Oct 2026 11:55:15 +0000
Message-ID: <575957.rc4313499381@nixpkgs.nixlore.dev>
In-Reply-To: <575957.patch.6d93eff5695b@nixpkgs.nixlore.dev>
References: <575957@nixpkgs.nixlore.dev> <575957.patch.6d93eff5695b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575957#discussion_r4313499381
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/xiaomi_miio_fan/package.nix b/pkgs/servers/home-assistant/custom-components/xiaomi_miio_fan/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  };
> +
> +  dependencies = [
> +    construct
> +    python-miio
> +  ];
> +
> +  # manifest pins construct==2.10.68

```suggestion
```
that will be out of date for the next version probably
