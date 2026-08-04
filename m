From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] calls: 49.1.1 -> 50.0
Date: Tue, 04 Aug 2026 18:13:54 +0000
Message-ID: <548412.rc3715071940@nixpkgs.nixlore.dev>
In-Reply-To: <548412.rc3714968152@nixpkgs.nixlore.dev>
References: <548412@nixpkgs.nixlore.dev> <548412.rc3714968152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548412#discussion_r3715071940
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/calls/package.nix b/pkgs/by-name/ca/calls/package.nix
> @@ -123,12 +124,20 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    };
> +  };
> +
>    meta = {
>      description = "Phone dialer and call handler";
>      longDescription = "GNOME Calls is a phone dialer and call handler. Setting NixOS option `programs.calls.enable = true` is recommended.";
>      homepage = "https://gitlab.gnome.org/GNOME/calls";
> +    changelog = "https://gitlab.gnome.org/GNOME/calls/-/blob/v${finalAttrs.version}/NEWS";

Argh, I was rebasing and was like "is this the right commit to add the change to" - and then didn't double check. Fixed.
