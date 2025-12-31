From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agorakit: fix composerVendor hash
Date: Wed, 31 Dec 2025 18:16:20 +0000
Message-ID: <475448.rc2655742106@nixpkgs.nixlore.dev>
In-Reply-To: <475448.rc2655734587@nixpkgs.nixlore.dev>
References: <475448@nixpkgs.nixlore.dev> <475448.rc2655734587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475448#discussion_r2655742106
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ag/agorakit/package.nix b/pkgs/by-name/ag/agorakit/package.nix
> @@ -27,7 +27,7 @@ php82.buildComposerProject2 (finalAttrs: {
>      runHook postInstall
>    '';
>  
> -  vendorHash = "sha256-cg9OIBvWX69yU6U6Ag/T3jScG2OUdpTqc+KwP6VyUHo=";
> +  vendorHash = "sha256-3Kxuvmb3eZN3ChW59b5rITgCe4NqPHIBHau1PBmxPis=";

https://github.com/NixOS/nixpkgs/issues/475465
