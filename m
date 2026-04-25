From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] qt5.qtwebengine: drop
Date: Sat, 25 Apr 2026 21:01:26 +0000
Message-ID: <480196.rc3142563640@nixpkgs.nixlore.dev>
In-Reply-To: <480196.patch.5a306a774696@nixpkgs.nixlore.dev>
References: <480196@nixpkgs.nixlore.dev> <480196.patch.5a306a774696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480196#discussion_r3142563640
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
> @@ -214,6 +214,10 @@ in
>      ] "The fourStoreEndpoint module has been removed")
>      (mkRemovedOptionModule [ "services" "fprot" ] "The corresponding package was removed from nixpkgs.")
>      (mkRemovedOptionModule [ "services" "frab" ] "The frab module has been removed")
> +    (mkRemovedOptionModule [
> +      "services"
> +      "globalprotect"
> +    ] "The corresponding package was removed from nixpkgs.")

Since I’d guess people are more likely to use the module than the package, maybe we should copy the rationale here.
