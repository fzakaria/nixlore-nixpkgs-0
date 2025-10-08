From: "sunworms" <sunworms@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mgba: fix cmake 4 for mgba
Date: Wed, 08 Oct 2025 10:44:13 +0000
Message-ID: <449851.rc2413432114@nixpkgs.nixlore.dev>
In-Reply-To: <449851.rc2413425500@nixpkgs.nixlore.dev>
References: <449851@nixpkgs.nixlore.dev> <449851.rc2413425500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449851#discussion_r2413432114
X-GitHub-Login: sunworms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mg/mgba/package.nix b/pkgs/by-name/mg/mgba/package.nix
> @@ -34,8 +34,8 @@ stdenv.mkDerivation (finalAttrs: {
>    src = fetchFromGitHub {
>      owner = "mgba-emu";
>      repo = "mgba";
> -    tag = finalAttrs.version;
> -    hash = "sha256-Za2o06odeisnrE3i7w54OeaPXHscZAaD1+EXii7bnuk=";
> +    rev = "e95b81f1f7b95161fbda81fa5e931e3bcb193ccf";

done!
