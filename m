From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openfoam: init at 2512
Date: Mon, 22 Jun 2026 20:11:35 +0000
Message-ID: <524003.rc3455146370@nixpkgs.nixlore.dev>
In-Reply-To: <524003.rc3422647307@nixpkgs.nixlore.dev>
References: <524003@nixpkgs.nixlore.dev> <524003.rc3422647307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524003#discussion_r3455146370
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

I'm not convinced this is correct in a cross-build, but that's fine for now I guess.
