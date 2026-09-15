From: "JordanDev-Foss" <JordanDev-Foss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] printer-driver-xprinter: init at 3.13.55
Date: Tue, 15 Sep 2026 08:57:50 +0000
Message-ID: <563458.rc4013823005@nixpkgs.nixlore.dev>
In-Reply-To: <563458.rc4012996372@nixpkgs.nixlore.dev>
References: <563458@nixpkgs.nixlore.dev> <563458.rc4012996372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563458#discussion_r4013823005
X-GitHub-Login: JordanDev-Foss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/printer-driver-xprinter/package.nix b/pkgs/by-name/pr/printer-driver-xprinter/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +    license = lib.licenses.unfree;
> +
> +    platforms = builtins.attrNames archMap;
> +
> +    maintainers = with lib.maintainers; [
> +      jordandev-foss
> +    ];
> +  };

Cleaned up the whitespace in meta.
