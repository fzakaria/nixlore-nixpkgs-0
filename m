From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-features-manager: fix meta.mainProgram and description
Date: Mon, 22 Dec 2025 02:48:56 +0000
Message-ID: <472441.rc2638458412@nixpkgs.nixlore.dev>
In-Reply-To: <472441.patch.d1150312dbf9@nixpkgs.nixlore.dev>
References: <472441@nixpkgs.nixlore.dev> <472441.patch.d1150312dbf9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472441#discussion_r2638458412
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-features-manager/package.nix b/pkgs/by-name/ca/cargo-features-manager/package.nix
> @@ -17,11 +17,11 @@ rustPlatform.buildRustPackage rec {
>    cargoHash = "sha256-1/bCyScvWQYeGZRitvksww4uvrzhifRBYcYPgGY2GRo=";
>  
>    meta = {
> -    description = "Command-line tool for managing Architectural Decision Records";
> +    description = "A TUI-like cli tool to manage the features of your rust-projects dependencies";

```suggestion
    description = "TUI-like cli tool to manage the features of your rust-projects dependencies";
```
