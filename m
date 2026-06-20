From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openfoam: init at 2512
Date: Sat, 20 Jun 2026 16:51:10 +0000
Message-ID: <524003.rc3447030819@nixpkgs.nixlore.dev>
In-Reply-To: <524003.rc3422647307@nixpkgs.nixlore.dev>
References: <524003@nixpkgs.nixlore.dev> <524003.rc3422647307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524003#discussion_r3447030819
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openfoam/package.nix b/pkgs/by-name/op/openfoam/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  dontUnpack = true;
> +
> +  nativeBuildInputs = [
> +    flex
> +    openmpi

I see, ok
