From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] docbook-xml: enable strictDeps, enable structuredAttrs
Date: Fri, 14 Aug 2026 20:37:10 +0000
Message-ID: <551970.rc3787012755@nixpkgs.nixlore.dev>
In-Reply-To: <551970.patch.555cbe936805@nixpkgs.nixlore.dev>
References: <551970@nixpkgs.nixlore.dev> <551970.patch.555cbe936805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551970#discussion_r3787012755
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/sgml+xml/schemas/xml-dtd/docbook/generic.nix b/pkgs/data/sgml+xml/schemas/xml-dtd/docbook/generic.nix
> @@ -31,6 +33,8 @@ stdenv.mkDerivation {
>      runHook postInstall

But no `preInstall`? strange
