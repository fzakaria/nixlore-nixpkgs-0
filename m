From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noogle-search: init at 0.2.0
Date: Fri, 13 Feb 2026 09:37:38 +0000
Message-ID: <487263.rc2803237827@nixpkgs.nixlore.dev>
In-Reply-To: <487263.rc2802560528@nixpkgs.nixlore.dev>
References: <487263@nixpkgs.nixlore.dev> <487263.rc2802560528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487263#discussion_r2803237827
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noogle-search/package.nix b/pkgs/by-name/no/noogle-search/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Search Noogle functions with fzf";
> +    homepage = "https://github.com/argosnothing/noogle-search";
> +    license = lib.licenses.gpl3Plus;
> +    mainProgram = "noogle-search";
> +    maintainers = with lib.maintainers; [ argos_nothing ];

This is already set by `buildRustPackage`, so it's not really neded.
https://github.com/NixOS/nixpkgs/blob/cad7345a2a2832bc49e898e9480b77adca69f419/pkgs/build-support/rust/build-rust-package/default.nix#L178-L182
