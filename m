From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tsidp: init at 0.0.4, nixos/tsidp: init module
Date: Thu, 09 Oct 2025 04:39:08 +0000
Message-ID: <446033.rc2415549653@nixpkgs.nixlore.dev>
In-Reply-To: <446033.patch.f655c05f894f@nixpkgs.nixlore.dev>
References: <446033@nixpkgs.nixlore.dev> <446033.patch.f655c05f894f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446033#discussion_r2415549653
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ts/tsidp/package.nix b/pkgs/by-name/ts/tsidp/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-obtcJTg7V4ij3fGVmZMD7QQwKJX6K5PPslpM1XKCk9Q=";
> +
> +  meta = {
> +    homepage = "https://github.com/tailscale/tsidp";
> +    changelog = "https://github.com/tailscale/tsidp/releases/tag/v${finalAttrs.version}";
> +    description = "Simple OIDC / OAuth Identity Provider (IdP) server for your tailnet.";

```suggestion
    description = "Simple OIDC / OAuth Identity Provider (IdP) server for your tailnet";
```
