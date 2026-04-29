From: "w-lfchen" <w-lfchen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obsidian: use arm64 tarball on aarch64-linux
Date: Wed, 29 Apr 2026 23:18:40 +0000
Message-ID: <514163.rc3164752902@nixpkgs.nixlore.dev>
In-Reply-To: <514163.rc3159905598@nixpkgs.nixlore.dev>
References: <514163@nixpkgs.nixlore.dev> <514163.rc3159905598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514163#discussion_r3164752902
X-GitHub-Login: w-lfchen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/obsidian/package.nix b/pkgs/by-name/ob/obsidian/package.nix
> @@ -37,17 +37,28 @@ let
> [...]
> +    };
> +
> +    x86_64-darwin = fetchurl {
> +      url = "https://github.com/obsidianmd/obsidian-releases/releases/download/v${version}/Obsidian-${version}.dmg";
> +      hash = "sha256-O4XBO0zlVRLobhcKfNKklOLbaVrIiMBgHhU8uFt3iBs=";
> +    };
> +
> +    aarch64-darwin = x86_64-darwin;

i see, thank you
can't test this unfortunately so i'll leave it up to others

update: i can't seem to resolve this conversation to collapse the thread? consider it resolved
