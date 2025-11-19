From: "aleclearmind" <aleclearmind@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nitchrevived: init
Date: Wed, 19 Nov 2025 21:21:24 +0000
Message-ID: <463239.rc2543606276@nixpkgs.nixlore.dev>
In-Reply-To: <463239.patch.c2b83d456850@nixpkgs.nixlore.dev>
References: <463239@nixpkgs.nixlore.dev> <463239.patch.c2b83d456850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463239#discussion_r2543606276
X-GitHub-Login: aleclearmind
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nitchrevived/package.nix b/pkgs/by-name/ni/nitchrevived/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    cp src/nitchrevived $out/bin/
> +  '';
> +
> +  meta = with lib; {
> +    description = "Incredibly fast system fetch written in Nim";
> +    homepage = "https://github.com/gnuvalerie/nitchrevived";
> +    license = licenses.mit;
> +    maintainers = [ maintainers.gnuvalerie ];

You have to add yourself to `maintainer-list.nix` in a separate commit.

> If this is your first package in nixpkgs, add yourself in https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix in a separate commit.

[Source](https://nixos.wiki/wiki/Nixpkgs/Create_and_debug_packages#Both_source_code_packages_and_binary_packages)
