From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] impactor: init at 2.5.0
Date: Wed, 10 Jun 2026 12:50:39 +0000
Message-ID: <530056.rc3388413904@nixpkgs.nixlore.dev>
In-Reply-To: <530056.patch.c7431c14ae15@nixpkgs.nixlore.dev>
References: <530056@nixpkgs.nixlore.dev> <530056.patch.c7431c14ae15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530056#discussion_r3388413904
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/impactor/package.nix b/pkgs/by-name/im/impactor/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Feature-rich iOS/tvOS sideloading application";
> +    homepage = "https://impactor.claration.dev";
> +    changelog = "https://github.com/claration/Impactor/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/claration/Impactor/releases/tag/${finalAttrs.src.tag}";
```
nitpick
