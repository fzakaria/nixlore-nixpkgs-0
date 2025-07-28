From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanban-bash: init at 0-unstable-2025-09-16
Date: Mon, 28 Jul 2025 17:23:33 +0000
Message-ID: <428701.rc2237359444@nixpkgs.nixlore.dev>
In-Reply-To: <428701.patch.20f6ac96dcd5@nixpkgs.nixlore.dev>
References: <428701@nixpkgs.nixlore.dev> <428701.patch.20f6ac96dcd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428701#discussion_r2237359444
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kanban-bash/package.nix b/pkgs/by-name/ka/kanban-bash/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +    repo = "kanban.bash";
> +    rev = "325e2c0c3e75f6bb2106d15107559bc1eea6fd5d";
> +    hash = "sha256-OE4kKixNG172yMR5vp5O4STq9fGdJVWLIt7j6deNxhI=";
> +  };
> +  patches = [
> +    # bug fix for linux
> +    (fetchpatch2 {
> +      url = "https://github.com/coderofsalvation/kanban.bash/pull/45.patch?full_index=1";

maybe this could be merged upstream?
