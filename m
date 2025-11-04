From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regex-cli: adopt, add updateScript
Date: Tue, 04 Nov 2025 04:56:26 +0000
Message-ID: <458289.rc2488687481@nixpkgs.nixlore.dev>
In-Reply-To: <458289.rc2488531568@nixpkgs.nixlore.dev>
References: <458289@nixpkgs.nixlore.dev> <458289.rc2488531568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458289#discussion_r2488687481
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

Ah, I apologize. This package uses fetchCrate instead of fetchFromGitHub. :+1:
