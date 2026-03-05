From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] searchix: init at 0.4.4
Date: Thu, 05 Mar 2026 17:16:03 +0000
Message-ID: <496233.rc2891276707@nixpkgs.nixlore.dev>
In-Reply-To: <496233.patch.f7f476c9c28c@nixpkgs.nixlore.dev>
References: <496233@nixpkgs.nixlore.dev> <496233.patch.f7f476c9c28c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496233#discussion_r2891276707
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/searchix/package.nix b/pkgs/by-name/se/searchix/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  meta = with lib; {
> +    description = "Search tool for options and packages in the NixOS ecosystem";
> +    homepage = "https://searchix.ovh/";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [
> +      airone01
> +      BatteredBunny
> +    ];

```suggestion
    ];
    mainPackage = "???";
```
Also, if applicable, consider adding `versionCheckHook`.
See: https://github.com/NixOS/nixpkgs/blob/1bda871606bed7dbe34d7a1b4e333a1c1e056087/pkgs/by-name/ai/air-formatter/package.nix#L23-L26
