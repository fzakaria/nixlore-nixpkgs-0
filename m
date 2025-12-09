From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gogogadget: init at 0.1.0
Date: Tue, 09 Dec 2025 05:27:36 +0000
Message-ID: <466733.rc2601144736@nixpkgs.nixlore.dev>
In-Reply-To: <466733.patch.ca4808c65569@nixpkgs.nixlore.dev>
References: <466733@nixpkgs.nixlore.dev> <466733.patch.ca4808c65569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466733#discussion_r2601144736
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gogogadget/package.nix b/pkgs/by-name/go/gogogadget/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  fetchFromGitHub,
> +  versionCheckHook,
> +  nix-update-script,
> +}:
> +
> +buildGoModule (finalAttrs: {
> +  pname = "gogogadget";
> +  version = "0.0.1-unstable-2023-03-30";

Let's see if we can get a release in a timely manner.

https://github.com/VigilantSys/GoGoGadget/issues/14
