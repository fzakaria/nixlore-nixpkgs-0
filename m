From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.luxer_one: init at 0-unstable-2023-03-27
Date: Sun, 10 Aug 2025 13:02:16 +0000
Message-ID: <432339.rc2265275838@nixpkgs.nixlore.dev>
In-Reply-To: <432339.patch.6eb15d0d4586@nixpkgs.nixlore.dev>
References: <432339@nixpkgs.nixlore.dev> <432339.patch.6eb15d0d4586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432339#discussion_r2265275838
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/luxer_one/package.nix b/pkgs/servers/home-assistant/custom-components/luxer_one/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +  buildHomeAssistantComponent,
> +  ruff,
> +}:
> +
> +buildHomeAssistantComponent rec {
> +  owner = "tjhorner";
> +  domain = "luxer";
> +  version = "0-unstable-2023-05-06";

```suggestion
  version = "0-unstable-2023-03-27";
```

This is the date of the last commit.

https://github.com/tjhorner/home-assistant-luxer-one/commit/f6a810034ab76e6a8635de755c4a1750e86b1674
