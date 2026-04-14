From: "toelke" <toelke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] okapi-ed: init at 0.4.1
Date: Tue, 14 Apr 2026 20:05:45 +0000
Message-ID: <505206.rc3082073320@nixpkgs.nixlore.dev>
In-Reply-To: <505206.rc3082069417@nixpkgs.nixlore.dev>
References: <505206@nixpkgs.nixlore.dev> <505206.rc3082069417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505206#discussion_r3082073320
X-GitHub-Login: toelke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ok/okapi-ed/package.nix b/pkgs/by-name/ok/okapi-ed/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  ripgrep,
> +  rustPlatform,
> +  versionCheckHook,
> +}:
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  __structuredAttrs = true;
> +
> +  pname = "okapi-ed";

It's what upstream uses: https://github.com/nk9/okapi/blob/193f3e8522258b80a8ab11b0712bba05cf7c643b/Cargo.toml#L2
