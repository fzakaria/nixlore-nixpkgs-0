From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib.licenses: Introduce FSFAP license
Date: Mon, 03 Aug 2026 17:10:29 +0000
Message-ID: <548876.rc3706177179@nixpkgs.nixlore.dev>
In-Reply-To: <548876.patch.d8ead6d05e5c@nixpkgs.nixlore.dev>
References: <548876@nixpkgs.nixlore.dev> <548876.patch.d8ead6d05e5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548876#discussion_r3706177179
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses/licenses.nix b/lib/licenses/licenses.nix
> @@ -925,6 +925,11 @@ lib.mapAttrs mkLicense (
>        redistributable = true;
>      };
>  
> +    fsfap = {
> +      spdxId = "FSFAP";
> +      fullName = "FSF All Permissive License";

That's not really enough information, we should link the canonical license text and mark it as free/redistributable, at the very least.
