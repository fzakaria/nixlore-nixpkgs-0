From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cerberus: Fix runtime path look-up
Date: Mon, 13 Oct 2025 23:12:13 +0000
Message-ID: <445142.rc2427532984@nixpkgs.nixlore.dev>
In-Reply-To: <445142.rc2427440233@nixpkgs.nixlore.dev>
References: <445142@nixpkgs.nixlore.dev> <445142.rc2427440233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445142#discussion_r2427532984
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/cerberus/package.nix b/pkgs/by-name/ce/cerberus/package.nix
> @@ -17,15 +21,32 @@ ocamlPackages.buildDunePackage {
>      hash = "sha256-++fCZvk4ee166eciipTQ8GId6DWrG6aonAzHpK/10f0=";
>    };
>  
> +  patches = [
> +    (fetchpatch {

Can you please either:
1. Wrap these tiny nits into your overall reviews
2. Ignore it
because it's pretty annoying to have a 1+ week review latency just for stupid nits.
