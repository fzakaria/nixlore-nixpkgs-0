From: "ceedubs" <ceedubs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unison-ucm: 0.5.42 -> 0.5.47
Date: Tue, 09 Sep 2025 12:24:46 +0000
Message-ID: <441446.rc2333358210@nixpkgs.nixlore.dev>
In-Reply-To: <441446.patch.688514126ef6@nixpkgs.nixlore.dev>
References: <441446@nixpkgs.nixlore.dev> <441446.patch.688514126ef6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441446#discussion_r2333358210
X-GitHub-Login: ceedubs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unison-ucm/package.nix b/pkgs/by-name/un/unison-ucm/package.nix
> @@ -50,9 +50,10 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    installPhase = ''
>      mkdir -p $out/{bin,lib}
> -    mv runtime $out/lib/runtime

Context for other reviewers: the `runtime` dir contained an alternate runtime that has been abandoned (for now at least).
