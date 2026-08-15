From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] docbook-xml: enable strictDeps, enable structuredAttrs
Date: Sat, 15 Aug 2026 11:31:20 +0000
Message-ID: <551970.rc3789272742@nixpkgs.nixlore.dev>
In-Reply-To: <551970.rc3787012755@nixpkgs.nixlore.dev>
References: <551970@nixpkgs.nixlore.dev> <551970.rc3787012755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551970#discussion_r3789272742
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/sgml+xml/schemas/xml-dtd/docbook/generic.nix b/pkgs/data/sgml+xml/schemas/xml-dtd/docbook/generic.nix
> @@ -31,6 +33,8 @@ stdenv.mkDerivation {
>      runHook postInstall

Technically, I guess also runHook pre/postUnpack should be present.

The last time the structure of these files was manually touched seems to be 2017, so this is almost ancient history.
