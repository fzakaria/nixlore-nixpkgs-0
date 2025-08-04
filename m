From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: standardize descriptions according to style guide
Date: Mon, 04 Aug 2025 10:29:28 +0000
Message-ID: <430180.rc2251074626@nixpkgs.nixlore.dev>
In-Reply-To: <430180.patch.a4e756ed03b1@nixpkgs.nixlore.dev>
References: <430180@nixpkgs.nixlore.dev> <430180.patch.a4e756ed03b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430180#discussion_r2251074626
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/postmoogle/package.nix b/pkgs/by-name/po/postmoogle/package.nix
> @@ -22,7 +22,7 @@ buildGoModule rec {
>    vendorHash = null;
> 
>    meta = {
> -    description = "Postmoogle is Matrix <-> Email bridge in a form of an SMTP server";
> +    description = "Matrix <-> Email bridge in a form of an SMTP server";

```suggestion
    description = "Matrix <-> Email bridge in form of an SMTP server";
```
