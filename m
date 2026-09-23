From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad: fix auto_connect failures
Date: Wed, 23 Sep 2026 14:19:52 +0000
Message-ID: <564824.rc4083473105@nixpkgs.nixlore.dev>
In-Reply-To: <564824.patch.08db0d94eca8@nixpkgs.nixlore.dev>
References: <564824@nixpkgs.nixlore.dev> <564824.patch.08db0d94eca8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564824#discussion_r4083473105
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/mullvad/package.nix b/pkgs/by-name/mu/mullvad/package.nix
> @@ -69,6 +70,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      installShellFiles
>      pkg-config
>      protobuf
> +    makeWrapper

We should opt for the binary wrapper instead.
