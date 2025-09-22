From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] idris2: Move to by-name, clean-up, add `withPackages` helper, make unwrapped compiler
Date: Mon, 22 Sep 2025 15:25:54 +0000
Message-ID: <445120.rc2368999859@nixpkgs.nixlore.dev>
In-Reply-To: <445120.rc2368507678@nixpkgs.nixlore.dev>
References: <445120@nixpkgs.nixlore.dev> <445120.rc2368507678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445120#discussion_r2368999859
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/id/idris2/package.nix b/pkgs/by-name/id/idris2/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +    self:
> +    let
> +      inherit (self) callPackage;
> +    in
> +    {
> +      # Compiler version & repo
> +      idris2-version = "0.7.0";
> +      idris2-src = fetchFromGitHub {

Alright!
