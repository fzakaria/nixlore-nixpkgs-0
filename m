From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] various: fix builds and unbreak on darwin
Date: Sun, 01 Nov 2026 18:06:52 +0000
Message-ID: <581583.rc4436763689@nixpkgs.nixlore.dev>
In-Reply-To: <581583.patch.820243cc0140@nixpkgs.nixlore.dev>
References: <581583@nixpkgs.nixlore.dev> <581583.patch.820243cc0140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581583#discussion_r4436763689
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-chain/package.nix b/pkgs/by-name/gi/git-chain/package.nix
> @@ -41,8 +41,6 @@ rustPlatform.buildRustPackage {
>    passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
>  
>    meta = {
> -    # last successful hydra build on darwin was in 2024
> -    broken = stdenv.hostPlatform.isDarwin;

You know the drill by now
