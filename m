From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/goupile: init; goupile: init at 3.12.1
Date: Wed, 18 Mar 2026 11:42:28 +0000
Message-ID: <470416.rc2952820617@nixpkgs.nixlore.dev>
In-Reply-To: <470416.patch.cd499f48bef2@nixpkgs.nixlore.dev>
References: <470416@nixpkgs.nixlore.dev> <470416.patch.cd499f48bef2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470416#discussion_r2952820617
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goupile/package.nix b/pkgs/by-name/go/goupile/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +  profile ? "Paranoid",
> +}:
> +
> +assert lib.assertOneOf "profile" profile [
> +  "Fast"
> +  "Debug"
> +  "Paranoid"
> +];

Might want to provide some message about available options with assertMsg?  Vaguely recall that nix only print the first line of the source code.
