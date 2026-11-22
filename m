From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-{tool,uefi-stub}: init at 1.2.0
Date: Sun, 22 Nov 2026 00:43:51 +0000
Message-ID: <496059.rc4655803705@nixpkgs.nixlore.dev>
In-Reply-To: <496059.patch.8027dc88eaf1@nixpkgs.nixlore.dev>
References: <496059@nixpkgs.nixlore.dev> <496059.patch.8027dc88eaf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496059#discussion_r4655803705
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lanzaboote-uefi-stub/package.nix b/pkgs/by-name/la/lanzaboote-uefi-stub/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  __structuredAttrs = true;
> +
> +  meta = {
> +    description = "Lanzaboote UEFI stub for SecureBoot enablement on NixOS systems";

```suggestion
    description = "Lanzaboote UEFI stub for UEFI Secure Boot enablement on NixOS systems";
```
