From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant.custom-components.rako: init at 0.0.6
Date: Thu, 02 Oct 2025 11:11:27 +0000
Message-ID: <447283.rc2398366714@nixpkgs.nixlore.dev>
In-Reply-To: <447283.patch.5264372851a0@nixpkgs.nixlore.dev>
References: <447283@nixpkgs.nixlore.dev> <447283.patch.5264372851a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447283#discussion_r2398366714
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/rako/package.nix b/pkgs/servers/home-assistant/custom-components/rako/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  dependencies = [ rakopy ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = with lib; {
> +    description = "Home Assistant integration for Rako Controls";
> +    changelog = "https://github.com/princekama/home-assistant-rako/releases/tag/v${version}";

```suggestion
    changelog = "https://github.com/princekama/home-assistant-rako/releases/tag/${src.tag}";
```
