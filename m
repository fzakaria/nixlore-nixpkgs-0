From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.local_openai: init at 1.6.0
Date: Sat, 23 May 2026 14:18:39 +0000
Message-ID: <523320.rc3292906233@nixpkgs.nixlore.dev>
In-Reply-To: <523320.patch.227390cd4794@nixpkgs.nixlore.dev>
References: <523320@nixpkgs.nixlore.dev> <523320.patch.227390cd4794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523320#discussion_r3292906233
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/local_openai/package.nix b/pkgs/servers/home-assistant/custom-components/local_openai/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  dependencies = [
> +    openai
> +    demoji
> +  ];
> +
> +  meta = {
> +    changelog = "https://github.com/skye-harris/hass_local_openai_llm/releases/tag/${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/skye-harris/hass_local_openai_llm/releases/tag/${finalAttrs.src.tag}";
```

That's the semantically correct value.
