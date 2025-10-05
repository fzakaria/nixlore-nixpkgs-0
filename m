From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs.formats.plist: init
Date: Sun, 05 Oct 2025 21:21:39 +0000
Message-ID: <448839.rc2404673293@nixpkgs.nixlore.dev>
In-Reply-To: <448839.patch.948a89c96bdf@nixpkgs.nixlore.dev>
References: <448839@nixpkgs.nixlore.dev> <448839.patch.948a89c96bdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448839#discussion_r2404673293
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -1125,4 +1125,29 @@ optionalAttrs allowAliases aliases
>      else
>        throw "pkgs.formats.xml: Unknown format: ${format}";
>  
> +  plist =

based on `plist` i fail to think of `PropertyList`. There are too many thinks that could us the `p` as a shortname. can we rename this to `propertyList` instead?
