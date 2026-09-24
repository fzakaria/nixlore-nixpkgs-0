From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ut2004: init at OldUnreal patch 3374-preview-23
Date: Thu, 24 Sep 2026 23:08:16 +0000
Message-ID: <519077.rc4099377890@nixpkgs.nixlore.dev>
In-Reply-To: <519077.rc4028420337@nixpkgs.nixlore.dev>
References: <519077@nixpkgs.nixlore.dev> <519077.rc4028420337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519077#discussion_r4099377890
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10088,6 +10088,8 @@ with pkgs;
>  
>    ultrastar-manager = libsForQt5.callPackage ../tools/misc/ultrastar-manager { };
>  
> +  ut2004Packages = recurseIntoAttrs (callPackage ../by-name/ut/ut2004/packages.nix { });
> +

Ah, cool. Missed they added that with the new `by-name` structure. Forgot I said anything.
