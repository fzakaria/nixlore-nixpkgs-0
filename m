From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib.licenses: Introduce FSFAP license
Date: Mon, 03 Aug 2026 17:13:17 +0000
Message-ID: <548876.rc3706193953@nixpkgs.nixlore.dev>
In-Reply-To: <548876.rc3706177179@nixpkgs.nixlore.dev>
References: <548876@nixpkgs.nixlore.dev> <548876.rc3706177179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548876#discussion_r3706193953
X-GitHub-Login: alyssais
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

spdxId provides the canonical license text, and free is the default.  This is how licenses in SPDX are normally defined — look at others in the file.
