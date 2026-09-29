From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luker: init at 2.10.0
Date: Tue, 29 Sep 2026 07:09:34 +0000
Message-ID: <568127.rc4130607203@nixpkgs.nixlore.dev>
In-Reply-To: <568127.patch.842ac7e4291c@nixpkgs.nixlore.dev>
References: <568127@nixpkgs.nixlore.dev> <568127.patch.842ac7e4291c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568127#discussion_r4130607203
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/luker/package.nix b/pkgs/by-name/lu/luker/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "SillyTavern fork focused on customizable AI chat interfaces";
> +    homepage = "https://github.com/funnycups/Luker";
> +    changelog = "https://github.com/funnycups/Luker/releases/tag/v${finalAttrs.version}";
> +    downloadPage = "https://github.com/funnycups/Luker/releases";
> +    license = lib.licenses.agpl3Only;

```suggestion
    license = lib.licenses.agpl3Plus;
```
e.g. https://github.com/funnycups/Luker/blob/76f4e96ed72a26619bca9f5b3fe2045711204a67/src/luker-dispatch/providers/sd/webui.js#L1
