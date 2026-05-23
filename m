From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.closest_intent: init at 0.1.0
Date: Sat, 23 May 2026 13:00:35 +0000
Message-ID: <523058.rc3292803933@nixpkgs.nixlore.dev>
In-Reply-To: <523058.patch.2d8469b01018@nixpkgs.nixlore.dev>
References: <523058@nixpkgs.nixlore.dev> <523058.patch.2d8469b01018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523058#discussion_r3292803933
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/closest_intent/package.nix b/pkgs/servers/home-assistant/custom-components/closest_intent/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  rapidfuzz,
> +  # Test dependencies
> +  pytestCheckHook,
> +  pytest-asyncio,
> +  pyyaml,
> +}:
> +
> +buildHomeAssistantComponent rec {

```suggestion
buildHomeAssistantComponent (finalAttrs: {
```

just one more migration, sorry :)
