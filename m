From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] home-assistant: 2026.11.2 -> 2026.11.3
Date: Mon, 23 Nov 2026 23:55:49 +0000
Message-ID: <592317.rc4673642476@nixpkgs.nixlore.dev>
In-Reply-To: <592317.patch.de943198ab15@nixpkgs.nixlore.dev>
References: <592317@nixpkgs.nixlore.dev> <592317.patch.de943198ab15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592317#discussion_r4673642476
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/kiosk-mode/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/kiosk-mode/package.nix
> @@ -12,20 +12,20 @@ let
> [...]
> -    hash = "sha256-pEOtM/zScNkS5day3/+NLnlDKBz/wclQFn1BgFLjzfw=";
> +    hash = "sha256-s+P1WL/tPZY6+I04NNV37VPhOVBrlS+QN+eRXbbXkFc=";
>    };
>  
>    pnpmDeps = fetchPnpmDeps {
>      inherit (finalAttrs) pname version src;
>      inherit pnpm;
>      fetcherVersion = 3;

We should bump this to 5
