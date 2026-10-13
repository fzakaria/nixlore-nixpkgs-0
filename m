From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cleanuparr: init at 2.10.12
Date: Tue, 13 Oct 2026 11:30:37 +0000
Message-ID: <561246.rc4258057814@nixpkgs.nixlore.dev>
In-Reply-To: <561246.rc4248075098@nixpkgs.nixlore.dev>
References: <561246@nixpkgs.nixlore.dev> <561246.rc4248075098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561246#discussion_r4258057814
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

just double checked, this does not apply, cleanuparr has no cmd line options that check the version
