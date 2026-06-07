From: "fred-drake" <fred-drake@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] traceway-cli: init at 1.8.14
Date: Sun, 07 Jun 2026 17:06:45 +0000
Message-ID: <528966.rc3369748225@nixpkgs.nixlore.dev>
In-Reply-To: <528966.rc3369518037@nixpkgs.nixlore.dev>
References: <528966@nixpkgs.nixlore.dev> <528966.rc3369518037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528966#discussion_r3369748225
X-GitHub-Login: fred-drake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/traceway/package.nix b/pkgs/by-name/tr/traceway/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +  nix-update-script,
> +}:
> +
> +buildGoModule (finalAttrs: {
> +  __structuredAttrs = true;
> +
> +  pname = "traceway";
> +  version = "1.7.32";

Bumped to 1.7.33 via the package`s own updateScript (`nix-update --version-regex "cli/v([0-9.]+)"`). src hash updated; vendorHash unchanged (deps identical between the two releases). Commit retitled `traceway: init at 1.7.33`.
