From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] home-assistant: 2026.10.4 -> 2026.11.1
Date: Fri, 06 Nov 2026 20:30:57 +0000
Message-ID: <583840.rc4497280376@nixpkgs.nixlore.dev>
In-Reply-To: <583840.patch.e997d4016f9f@nixpkgs.nixlore.dev>
References: <583840@nixpkgs.nixlore.dev> <583840.patch.e997d4016f9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583840#discussion_r4497280376
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/update-custom-components-custom-lovelace-modules.sh b/pkgs/servers/home-assistant/update-custom-components-custom-lovelace-modules.sh
> @@ -0,0 +1,12 @@
> +#!/usr/bin/env nix-shell
> +#! nix-shell -i bash -p nix-update
> +
> +cd "${BASH_SOURCE[0]%/*}/../../.." || exit 5
> +
> +for package_set in custom-components custom-lovelace-modules; do

```suggestion
for package_set in custom-components custom-lovelace-modules themes; do
```
