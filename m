From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix-app-center: init at 0.3.0
Date: Tue, 10 Nov 2026 21:10:38 +0000
Message-ID: <572603.rc4530582921@nixpkgs.nixlore.dev>
In-Reply-To: <572603.patch.c14f9e795a15@nixpkgs.nixlore.dev>
References: <572603@nixpkgs.nixlore.dev> <572603.patch.c14f9e795a15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572603#discussion_r4530582921
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-app-center/package.nix b/pkgs/by-name/ni/nix-app-center/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +      module = nixosTests.nix-app-center;
> +    };
> +  };
> +
> +  meta = {
> +    description = "Declarative app store for NixOS and Home Manager, built around try first";
> +    homepage = "https://github.com/SPTApyo/nix-app-center";
> +    changelog = "https://github.com/SPTApyo/nix-app-center/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/SPTApyo/nix-app-center/releases/tag/${finalAttrs.src.tag}";
```
