From: "knightfemale" <knightfemale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] python3Packages.deeptutor: init at 1.4.2
Date: Tue, 30 Jun 2026 07:33:10 +0000
Message-ID: <535249.rc3496945844@nixpkgs.nixlore.dev>
In-Reply-To: <535249.patch.8e0424acad99@nixpkgs.nixlore.dev>
References: <535249@nixpkgs.nixlore.dev> <535249.patch.8e0424acad99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535249#discussion_r3496945844
X-GitHub-Login: knightfemale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -654,6 +660,7 @@ mapAliases {
>    Wand = throw "'Wand' has been renamed to/replaced by 'wand'"; # Converted to throw 2025-10-29
>    WazeRouteCalculator = throw "'WazeRouteCalculator' has been renamed to/replaced by 'wazeroutecalculator'"; # Converted to throw 2025-10-29
>    websocket_client = throw "'websocket_client' has been renamed to/replaced by 'websocket-client'"; # Converted to throw 2025-10-29
> +  wecom-aibot-python-sdk = throw "'wecom-aibot-python-sdk'  has been renamed to/replaced by 'wecom-aibot-sdk'"; # added 2026-06-25

```suggestion
  wecom-aibot-python-sdk = throw "'wecom-aibot-python-sdk' has been renamed to/replaced by 'wecom-aibot-sdk'"; # added 2026-06-25
```
