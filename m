From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: standardize descriptions according to style guide
Date: Mon, 04 Aug 2025 10:40:54 +0000
Message-ID: <430180.rc2251097746@nixpkgs.nixlore.dev>
In-Reply-To: <430180.patch.a4e756ed03b1@nixpkgs.nixlore.dev>
References: <430180@nixpkgs.nixlore.dev> <430180.patch.a4e756ed03b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430180#discussion_r2251097746
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xf/xfitter/package.nix b/pkgs/by-name/xf/xfitter/package.nix
> @@ -73,7 +73,7 @@ stdenv.mkDerivation {
>    '';
>  
>    meta = with lib; {
> -    description = "XFitter project is an open source QCD fit framework ready to extract PDFs and assess the impact of new data";
> +    description = "Open source QCD fit framework desinged to extract PDFs and assess the impact of new data";

```suggestion
    description = "Open source QCD fit framework designed to extract PDFs and assess the impact of new data";
```
