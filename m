From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resticprofile: 0.31.0 -> 0.33.1
Date: Thu, 13 Aug 2026 18:16:12 +0000
Message-ID: <508193.rc3777976573@nixpkgs.nixlore.dev>
In-Reply-To: <508193.rc3091287691@nixpkgs.nixlore.dev>
References: <508193@nixpkgs.nixlore.dev> <508193.rc3091287691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508193#discussion_r3777976573
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/resticprofile/package.nix b/pkgs/by-name/re/resticprofile/package.nix
> @@ -57,6 +54,15 @@ buildGoModule (finalAttrs: {
>      rm util/tempdir_test.go # expects normal environment
>    '';
>  
> +  checkFlags =
> +    let
> +      skippedTests = [
> +        # mount: fusermount: exec: "fusermount": executable file not found in $PATH

will it even run in the sandbox?
