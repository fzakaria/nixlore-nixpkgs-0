From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regex-cli: adopt, add updateScript
Date: Tue, 04 Nov 2025 03:18:29 +0000
Message-ID: <458289.rc2488531568@nixpkgs.nixlore.dev>
In-Reply-To: <458289.patch.d7896d5ebde3@nixpkgs.nixlore.dev>
References: <458289@nixpkgs.nixlore.dev> <458289.patch.d7896d5ebde3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458289#discussion_r2488531568
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/regex-cli/package.nix b/pkgs/by-name/re/regex-cli/package.nix
> @@ -15,6 +16,8 @@ rustPlatform.buildRustPackage rec {
>  
>    cargoHash = "sha256-7fPoH6I8Okz8Oby45MIDdKBkbPgUPsaXd6XS3r3cRO8=";
>  
> +  passthru.updateScript = nix-update-script { };

How about also adding a restriction for the tag format? Tags in other formats are often uploaded to this repository.

https://github.com/user-attachments/assets/71a69114-e1f7-414b-8f5e-5d3f267f2ba1
