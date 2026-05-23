From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.closest_intent: init at 0.1.0
Date: Sat, 23 May 2026 14:46:36 +0000
Message-ID: <523058.rc3292957680@nixpkgs.nixlore.dev>
In-Reply-To: <523058.patch.2d8469b01018@nixpkgs.nixlore.dev>
References: <523058@nixpkgs.nixlore.dev> <523058.patch.2d8469b01018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523058#discussion_r3292957680
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/closest_intent/package.nix b/pkgs/servers/home-assistant/custom-components/closest_intent/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    pytestCheckHook
> +    pytest-asyncio
> +    pyyaml
> +  ];
> +
> +  pytestFlags = [
> +    "--asyncio-mode=auto"
> +  ];

https://github.com/charludo/hass-closest-intent/blob/6d92603b9a9ad0785cadce99c5d98be256e59754/pyproject.toml#L60

Why do we need this?
