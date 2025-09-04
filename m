From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/53] home-assistant: 2025.8.3 -> 2025.9.0
Date: Thu, 04 Sep 2025 23:25:21 +0000
Message-ID: <440176.rc2323740564@nixpkgs.nixlore.dev>
In-Reply-To: <440176.patch.c7e477ca3b3d@nixpkgs.nixlore.dev>
References: <440176@nixpkgs.nixlore.dev> <440176.patch.c7e477ca3b3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440176#discussion_r2323740564
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/intents.nix b/pkgs/servers/home-assistant/intents.nix
> @@ -62,13 +62,10 @@ buildPythonPackage rec {
> [...]
>    ];
>  
> -  # requires hassil 3.0.0, but Home Assistant is stuck on 2.2.3
> -  doCheck = false;
> -
>    meta = with lib; {
> -    changelog = "https://github.com/home-assistant/intents/releases/tag/${version}";
> +    changelog = "https://github.com/OHF-Voice/intents-package/releases/tag/${version}";

```suggestion
    changelog = "https://github.com/OHF-Voice/intents-package/releases/tag/${src.tag}";
```
