From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs.formats.plist: init
Date: Fri, 10 Oct 2025 06:29:00 +0000
Message-ID: <448839.rc2418632545@nixpkgs.nixlore.dev>
In-Reply-To: <448839.rc2404673293@nixpkgs.nixlore.dev>
References: <448839@nixpkgs.nixlore.dev> <448839.rc2404673293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448839#discussion_r2418632545
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -1125,4 +1125,29 @@ optionalAttrs allowAliases aliases
>      else
>        throw "pkgs.formats.xml: Unknown format: ${format}";
>  
> +  plist =

Yeah that's reasonable, this format is pretty much limited to Apple-related things.
