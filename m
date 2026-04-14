From: "zarins-zip" <zarins-zip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cupsd: hide desktop entry if webInterface is disabled
Date: Tue, 14 Apr 2026 15:53:10 +0000
Message-ID: <509993.rc3080762916@nixpkgs.nixlore.dev>
In-Reply-To: <509993.rc3080567060@nixpkgs.nixlore.dev>
References: <509993@nixpkgs.nixlore.dev> <509993.rc3080567060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509993#discussion_r3080762916
X-GitHub-Login: zarins-zip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/printing/cupsd.nix b/nixos/modules/services/printing/cupsd.nix
> @@ -40,6 +40,20 @@ let
> [...]
> +        preferLocalBuild = true;
> +      }
> +      ''
> +        mkdir -p $out/share/applications
> +        cd $out/share/applications
> +
> +        cp ${cups.out}/share/applications/cups.desktop .
> +        chmod +w cups.desktop

Done :+1:
