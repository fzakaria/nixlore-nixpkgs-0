From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] woeusb-ng: migrate to pyproject and modernize packaging
Date: Fri, 28 Nov 2025 14:41:35 +0000
Message-ID: <465788.rc2571880393@nixpkgs.nixlore.dev>
In-Reply-To: <465788.rc2571860864@nixpkgs.nixlore.dev>
References: <465788@nixpkgs.nixlore.dev> <465788.rc2571860864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465788#discussion_r2571880393
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/woeusb-ng/package.nix b/pkgs/by-name/wo/woeusb-ng/package.nix
> @@ -30,6 +30,12 @@ buildPythonApplication rec {
>        --replace-fail "/usr/" "$out/" \
>    '';
>  
> +  buildInputs = [
> +    p7zip
> +    parted
> +    grub2
> +  ];

The bot is right...
