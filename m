From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support/php: fix regression in `buildComposerProject2`
Date: Thu, 01 Jan 2026 19:04:04 +0000
Message-ID: <475201.rc2656554424@nixpkgs.nixlore.dev>
In-Reply-To: <475201.rc2656158437@nixpkgs.nixlore.dev>
References: <475201@nixpkgs.nixlore.dev> <475201.rc2656158437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475201#discussion_r2656554424
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firefly-iii/package.nix b/pkgs/by-name/fi/firefly-iii/package.nix
> @@ -39,6 +39,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      vendorHash = "sha256-fLL0FAhd8r2igiZZ+wb1gse+vembHS6rzUnKe9LXXmI=";
>    };
>  
> +  composerNoDev = true;

Actually, those flags should be set to true by default. Can you make the changes for that and revert your changes from `pkgs/by-name/fi/firefly-iii/package.nix`?
