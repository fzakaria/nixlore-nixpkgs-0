From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mudita-center: init at 3.2.0
Date: Tue, 30 Sep 2025 08:06:01 +0000
Message-ID: <446727.rc2390249694@nixpkgs.nixlore.dev>
In-Reply-To: <446727.patch.89fe37f31dc9@nixpkgs.nixlore.dev>
References: <446727@nixpkgs.nixlore.dev> <446727.patch.89fe37f31dc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446727#discussion_r2390249694
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/mudita-center/package.nix b/pkgs/by-name/mu/mudita-center/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +        };
> +      }
> +      .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.system}");
> +
> +  meta = {
> +    description = "Official updater for Mudita devices";
> +    homepage = "https://mudita.com/products/software-apps/mudita-center/";
> +    license = lib.licenses.gpl3;

```suggestion
    license = lib.licenses.gpl3Only;
```
