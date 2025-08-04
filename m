From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: standardize descriptions according to style guide
Date: Mon, 04 Aug 2025 10:32:20 +0000
Message-ID: <430180.rc2251080462@nixpkgs.nixlore.dev>
In-Reply-To: <430180.patch.a4e756ed03b1@nixpkgs.nixlore.dev>
References: <430180@nixpkgs.nixlore.dev> <430180.patch.a4e756ed03b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430180#discussion_r2251080462
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reindeer/package.nix b/pkgs/by-name/re/reindeer/package.nix
> @@ -27,7 +27,7 @@ rustPlatform.buildRustPackage rec {
>    passthru.updateScript = nix-update-script { };
>  
>    meta = with lib; {
> -    description = "Reindeer is a tool which takes Rust Cargo dependencies and generates Buck build rules";
> +    description = "Transform Rust Cargo dependencies into generated Buck build rules";

```suggestion
    description = "Generate Buck build rules from Rust Cargo dependencies";
```
