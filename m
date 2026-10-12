From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cleanuparr: init at 2.10.12
Date: Mon, 12 Oct 2026 12:51:05 +0000
Message-ID: <561246.rc4248198391@nixpkgs.nixlore.dev>
In-Reply-To: <561246.rc4248075098@nixpkgs.nixlore.dev>
References: <561246@nixpkgs.nixlore.dev> <561246.rc4248075098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561246#discussion_r4248198391
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cleanuparr/package.nix b/pkgs/by-name/cl/cleanuparr/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +  fetchNpmDeps,
> +  callPackage,
> +  makeWrapper,
> +}:
> +buildDotnetModule (finalAttrs: {
> +  pname = "cleanuparr";
> +  version = "2.10.5";
> +

oh huh, I've never seen this before, never added it to a package. I'm certainly not opposed to it, but it doesn't seem to get much use in nixpkgs
