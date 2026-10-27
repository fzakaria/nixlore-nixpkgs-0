From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] julia: add knownVulnerabilities to outdated branches
Date: Tue, 27 Oct 2026 21:19:58 +0000
Message-ID: <579571.rc4394298965@nixpkgs.nixlore.dev>
In-Reply-To: <579571.patch.f239a0d09923@nixpkgs.nixlore.dev>
References: <579571@nixpkgs.nixlore.dev> <579571.patch.f239a0d09923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579571#discussion_r4394298965
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/default.nix b/pkgs/development/compilers/julia/default.nix
> @@ -44,6 +50,9 @@ in
>    julia_112-bin = wrapJulia (
>      callPackage (import ./generic-bin.nix {
>        version = "1.12.7";
> +      knownVulnerabilities = [
> +        "Julia 1.12 has been superseded by 1.13 and receives infrequent updates. See https://julialang.org/downloads/."

For Julia 1.12, maybe this could use `meta.problems.removal.message` instead?
