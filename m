From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nbd: 3.25 -> 3.27.1
Date: Sat, 02 May 2026 12:11:35 +0000
Message-ID: <515240.rc3176601175@nixpkgs.nixlore.dev>
In-Reply-To: <515240.patch.be1f2b3b7d2f@nixpkgs.nixlore.dev>
References: <515240@nixpkgs.nixlore.dev> <515240.patch.be1f2b3b7d2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515240#discussion_r3176601175
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8811,10 +8811,13 @@ with pkgs;
>  
>    dejavu_fonts = lowPrio (callPackage ../data/fonts/dejavu-fonts { });
>  
> -  docbook_sgml_dtd_31 = callPackage ../data/sgml+xml/schemas/sgml-dtd/docbook/3.1.nix { };
> -
>    docbook_sgml_dtd_41 = callPackage ../data/sgml+xml/schemas/sgml-dtd/docbook/4.1.nix { };

How come this isn't folded in as well?
