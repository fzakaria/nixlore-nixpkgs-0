From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo-mcp: init at 2.8.0
Date: Tue, 03 Feb 2026 17:11:40 +0000
Message-ID: <486589.rc2760125354@nixpkgs.nixlore.dev>
In-Reply-To: <486589.patch.1fb1195f2e87@nixpkgs.nixlore.dev>
References: <486589@nixpkgs.nixlore.dev> <486589.patch.1fb1195f2e87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486589#discussion_r2760125354
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/forgejo-mcp/package.nix b/pkgs/by-name/fo/forgejo-mcp/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  buildGoModule,
> +  fetchFromGitea,
> +  nix-update-script,
> +}:
> +
> +buildGoModule rec {
> +  pname = "forgejo-mcp";
> +  version = "2.4.2";

Up to 2.8.0
https://codeberg.org/goern/forgejo-mcp/src/tag/v2.8.0
