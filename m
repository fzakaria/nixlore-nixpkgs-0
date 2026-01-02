From: "govindsi" <govindsi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] morse_cli: init at 1.16.4
Date: Fri, 02 Jan 2026 11:57:10 +0000
Message-ID: <475017.rc2657593911@nixpkgs.nixlore.dev>
In-Reply-To: <475017.rc2656588693@nixpkgs.nixlore.dev>
References: <475017@nixpkgs.nixlore.dev> <475017.rc2656588693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475017#discussion_r2657593911
X-GitHub-Login: govindsi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/morse_cli/package.nix b/pkgs/by-name/mo/morse_cli/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    repo = "morse_cli";
> +    tag = version;
> +    hash = "sha256-EhrKMMbWJ6gweAt2EudyO7vHZ9ITjRYagE4k+QuUnOo=";
> +  };
> +
> +  buildInputs = [
> +    pkg-config
> +    pkgconf

fixed@https://github.com/NixOS/nixpkgs/commit/b34b736094e942a48c5cd57f078dca2aabb7fe9f
