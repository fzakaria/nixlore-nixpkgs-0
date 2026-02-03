From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo-mcp: init at 2.8.0
Date: Tue, 03 Feb 2026 19:19:36 +0000
Message-ID: <486589.rc2760623923@nixpkgs.nixlore.dev>
In-Reply-To: <486589.rc2760249616@nixpkgs.nixlore.dev>
References: <486589@nixpkgs.nixlore.dev> <486589.rc2760249616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486589#discussion_r2760623923
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/forgejo-mcp/package.nix b/pkgs/by-name/fo/forgejo-mcp/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    hash = "sha256-2MSijIu//kLYB7xykixZR5KOO77/R5IYoozrbfMKmQ8=";
> +  };
> +
> +  vendorHash = "sha256-tOTRbc735TrIZ7fL9EywKLLlePKWMMCeuhbQJGHUuk4=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"

The version of the package on release is set as `dev`. See :  https://codeberg.org/goern/forgejo-mcp/src/tag/v2.8.0/main.go
This flag just makes the program aware of its own version.
