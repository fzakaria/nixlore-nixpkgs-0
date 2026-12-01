From: "lapo-luchini" <lapo-luchini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mcommander: init at 6.1.0
Date: Tue, 01 Dec 2026 08:35:20 +0000
Message-ID: <574321.rc4751271965@nixpkgs.nixlore.dev>
In-Reply-To: <574321.rc4688844512@nixpkgs.nixlore.dev>
References: <574321@nixpkgs.nixlore.dev> <574321.rc4688844512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574321#discussion_r4751271965
X-GitHub-Login: lapo-luchini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcommander/package.nix b/pkgs/by-name/mc/mcommander/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +    hash = "sha256-MvozvoFvm7QHBQaK57Rowq1kDerY2jeKh4ZWVi1Z/Yg=";
> +  };
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    gettext
> +    # man2hlp (doc build) is a perl script
> +    perl

`perl` is only used by some helpers at runtimey.
