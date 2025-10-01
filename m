From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.dreo: init at 1.3.3
Date: Wed, 01 Oct 2025 12:46:25 +0000
Message-ID: <447707.rc2394450787@nixpkgs.nixlore.dev>
In-Reply-To: <447707.patch.1e106f645359@nixpkgs.nixlore.dev>
References: <447707@nixpkgs.nixlore.dev> <447707.patch.1e106f645359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447707#discussion_r2394450787
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/dreo/package.nix b/pkgs/servers/home-assistant/custom-components/dreo/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +    tag = "v${version}";
> +    hash = "sha256-eAgqjAXNAY8kr7+49q+tikW3bDBJ0N0Rh5WJwzLYr8I=";
> +  };
> +
> +  dependencies = [ websockets ];
> +
> +  meta = with lib; {
> +    changelog = "https://github.com/JeffSteinbok/hass-dreo/releases/tag/v${version}";

```suggestion
    changelog = "https://github.com/JeffSteinbok/hass-dreo/releases/tag/${src.tag}";
```
