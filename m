From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mise: add git to nativeCheckInputs
Date: Wed, 06 May 2026 21:15:01 +0000
Message-ID: <517276.rc3197540270@nixpkgs.nixlore.dev>
In-Reply-To: <517276.patch.6bb4c2a4d072@nixpkgs.nixlore.dev>
References: <517276@nixpkgs.nixlore.dev> <517276.patch.6bb4c2a4d072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517276#discussion_r3197540270
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mise/package.nix b/pkgs/by-name/mi/mise/package.nix
> @@ -64,6 +64,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    nativeCheckInputs = [
>      cacert
>      cmake
> +    git

can we add a comment about why this is needed? like `# required by gix`
otherwise it's not clear, especially since we patch git later
