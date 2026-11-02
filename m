From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] julia: add knownVulnerabilities to outdated branches
Date: Mon, 02 Nov 2026 09:13:28 +0000
Message-ID: <579571.rc4440598158@nixpkgs.nixlore.dev>
In-Reply-To: <579571.rc4394298965@nixpkgs.nixlore.dev>
References: <579571@nixpkgs.nixlore.dev> <579571.rc4394298965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579571#discussion_r4440598158
X-GitHub-Login: taranarmo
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

Maybe, though it seems that there will be a release of 1.12 soon, once it lands we can drop either warning
