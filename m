From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Infinidream: init at 0.16.1
Date: Sun, 20 Sep 2026 20:19:58 +0000
Message-ID: <564296.rc4057982970@nixpkgs.nixlore.dev>
In-Reply-To: <564296.patch.df1f2d823206@nixpkgs.nixlore.dev>
References: <564296@nixpkgs.nixlore.dev> <564296.patch.df1f2d823206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564296#discussion_r4057982970
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/infinidream/package.nix b/pkgs/by-name/in/infinidream/package.nix
> @@ -0,0 +1,108 @@
> [...]
> +    if [ -f BuildData.json ]; then
> +      install -Dm644 BuildData.json "$out/bin/BuildData.json"
> +    fi
> +
> +    substituteInPlace ../infinidream.desktop \
> +      --replace-fail \
> +        "Exec=infinidream" \
> +        "Exec=$out/bin/infinidream"

```suggestion
```
This never actually got removed?
