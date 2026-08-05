From: "prescientmoon" <prescientmoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Wed, 05 Aug 2026 14:12:49 +0000
Message-ID: <547171.rc3721284340@nixpkgs.nixlore.dev>
In-Reply-To: <547171.rc3719034292@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev> <547171.rc3719034292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#discussion_r3721284340
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-vars/package.nix b/pkgs/by-name/ni/nixos-vars/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  '';
> +
> +  passthru.devShell = mkShell {
> +    packages = [
> +      python3
> +      bubblewrap
> +      ruff
> +      age # Here to ease playing with the age backend

The full devshell, or just the unrelated stuff?
