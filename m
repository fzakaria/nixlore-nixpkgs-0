From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tts-mod-vault: init at 1.3.0
Date: Thu, 02 Oct 2025 04:33:45 +0000
Message-ID: <447885.rc2396776897@nixpkgs.nixlore.dev>
In-Reply-To: <447885.patch.b48e11d14084@nixpkgs.nixlore.dev>
References: <447885@nixpkgs.nixlore.dev> <447885.patch.b48e11d14084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447885#discussion_r2396776897
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/tts-mod-vault/package.nix b/pkgs/by-name/tt/tts-mod-vault/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    tag = "v${version}";
> +    hash = "sha256-BTs+4QeyVJeg415uiNXww8twQwUInHfB8voWJjeVs20=";
> +  };
> +
> +  icon = fetchurl {
> +    url = "https://github.com/markomijic/TTS-Mod-Vault/raw/9a8eec2b009ee4b653863fa3d553a309a2d07431/assets/icon/tts_mod_vault_icon.png";
> +    hash = "sha256-xFQpVciuBdOxHCdK4IrskPd0gPeb3x5wklYLlR9vvnY=";
> +  };

it's already in the source, you can reference it by a relative path instead
```suggestion
```
