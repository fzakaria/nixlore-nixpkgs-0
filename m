From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microcad: init at 0.5.0
Date: Sat, 14 Mar 2026 17:23:25 +0000
Message-ID: <491431.rc2935554278@nixpkgs.nixlore.dev>
In-Reply-To: <491431.patch.2916a825307a@nixpkgs.nixlore.dev>
References: <491431@nixpkgs.nixlore.dev> <491431.patch.2916a825307a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491431#discussion_r2935554278
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/microcad/package.nix b/pkgs/by-name/mi/microcad/package.nix
> @@ -0,0 +1,223 @@
> [...]
> +  nix-update-script,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "microcad";
> +  version = "0.3.0";
> +
> +  src = fetchgit {

Please use `fetchFromCodeberg`.
