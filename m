From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] leanPackages.lean4: 4.29.0 -> 4.30.0
Date: Thu, 04 Jun 2026 21:30:42 +0000
Message-ID: <511524.rc3359015923@nixpkgs.nixlore.dev>
In-Reply-To: <511524.patch.b606786817d8@nixpkgs.nixlore.dev>
References: <511524@nixpkgs.nixlore.dev> <511524.patch.b606786817d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511524#discussion_r3359015923
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lean-modules/proofwidgets/default.nix b/pkgs/development/lean-modules/proofwidgets/default.nix
> @@ -7,44 +7,35 @@
> [...]
> +    hash = "sha256-ssWSr2qfsIbX25DidiVPm0tsLGjrhQhQ6YKPL0rfc1k=";
>    };
>    npmRoot = "widget";
>  
> -  # Lake's widgetJsAll target runs `npm clean-install` which wipes
> -  # node_modules and the patched shebangs that npmConfigHook applied.
> -  # Wrap npm to skip ci/clean-install (deps already installed) while
> -  # passing `npm run build` through — same pattern as llama-cpp/evcc.

Some comments in this file were lost (there are other comments above as well). Sorry for not catching this earlier.
