From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] COSMIC Beta 2
Date: Thu, 16 Oct 2025 17:09:16 +0000
Message-ID: <452317.rc2436771619@nixpkgs.nixlore.dev>
In-Reply-To: <452317.patch.4438277825b6@nixpkgs.nixlore.dev>
References: <452317@nixpkgs.nixlore.dev> <452317.patch.4438277825b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452317#discussion_r2436771619
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-greeter/package.nix b/pkgs/by-name/co/cosmic-greeter/package.nix
> @@ -72,7 +70,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
>  
>    preFixup = ''
>      libcosmicAppWrapperArgs+=(
> -      --prefix PATH : ${lib.makeBinPath [ cosmic-randr ]}

Why the move to module?  Commit message doesn't explain
