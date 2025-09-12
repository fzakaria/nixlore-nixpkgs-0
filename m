From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crates-lsp: init at 0.4.2
Date: Fri, 12 Sep 2025 06:42:18 +0000
Message-ID: <442055.rc2343156936@nixpkgs.nixlore.dev>
In-Reply-To: <442055.rc2342645254@nixpkgs.nixlore.dev>
References: <442055@nixpkgs.nixlore.dev> <442055.rc2342645254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442055#discussion_r2343156936
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crates-lsp/package.nix b/pkgs/by-name/cr/crates-lsp/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +    platforms = [
> +      "x86_64-linux"
> +      "aarch64-linux"
> +      "aarch64-darwin"
> +      "x86_64-darwin"
> +      "x86_64-windows"
> +    ];

the definition of `lib.platforms.all` far exceeds this list. i've handpicked them according to the available release binaries in the upstream repo.
