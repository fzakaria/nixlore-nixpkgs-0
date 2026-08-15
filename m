From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] docbook-xml: enable strictDeps, enable structuredAttrs
Date: Sat, 15 Aug 2026 11:34:41 +0000
Message-ID: <551970.rc3789277034@nixpkgs.nixlore.dev>
In-Reply-To: <551970.rc3787016656@nixpkgs.nixlore.dev>
References: <551970@nixpkgs.nixlore.dev> <551970.rc3787016656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551970#discussion_r3789277034
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/sgml+xml/schemas/xml-dtd/docbook/generic.nix b/pkgs/data/sgml+xml/schemas/xml-dtd/docbook/generic.nix
> @@ -31,6 +33,8 @@ stdenv.mkDerivation {
>      runHook postInstall
>    '';
>  
> +  __structuredAttrs = true;
> +
>    meta = {
>      branch = version;

I don't think so. I don't really feel like populating this for this PR though.
