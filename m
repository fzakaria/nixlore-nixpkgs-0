From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs.formats.plist: init
Date: Wed, 08 Oct 2025 03:19:51 +0000
Message-ID: <448839.rc2412401698@nixpkgs.nixlore.dev>
In-Reply-To: <448839.patch.948a89c96bdf@nixpkgs.nixlore.dev>
References: <448839@nixpkgs.nixlore.dev> <448839.patch.948a89c96bdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448839#discussion_r2412401698
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -1125,4 +1125,29 @@ optionalAttrs allowAliases aliases
>      else
>        throw "pkgs.formats.xml: Unknown format: ${format}";
>  
> +  plist =

I think the format looks good.

Could you add docs to `nixos/doc/manual/development/settings-options.section.md`?
