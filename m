From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] bonfire: init at 1.0.7-beta.4
Date: Mon, 17 Aug 2026 03:14:28 +0000
Message-ID: <550073.rc3793599706@nixpkgs.nixlore.dev>
In-Reply-To: <550073.rc3792685965@nixpkgs.nixlore.dev>
References: <550073@nixpkgs.nixlore.dev> <550073.rc3792685965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550073#discussion_r3793599706
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/bonfire.nix b/nixos/tests/bonfire.nix
> @@ -0,0 +1,119 @@
> [...]
> +      {
> +        # Explanation: increased to avoid:
> +        # Kernel panic - not syncing: Out of memory
> +        # as soon as running the initial migration of the PostgreSQL schema.
> +        virtualisation.memorySize = 4096;
> +
> +        environment.systemPackages = [
> +          # ToDo: check if those are required here

`pkgs.geckodriver` was not, I removed it.
