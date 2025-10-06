From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smithy-cli: init at 1.61.0
Date: Mon, 06 Oct 2025 18:23:04 +0000
Message-ID: <443536.rc2407837505@nixpkgs.nixlore.dev>
In-Reply-To: <443536.patch.499a50a93af7@nixpkgs.nixlore.dev>
References: <443536@nixpkgs.nixlore.dev> <443536.patch.499a50a93af7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443536#discussion_r2407837505
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smithy-cli/package.nix b/pkgs/by-name/sm/smithy-cli/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +  fetchzip,
> +  makeWrapper,
> +  jdk17_headless,
> +}:
> +
> +stdenvNoCC.mkDerivation (
> +  finalAttrs:
> +  let

Formatting, the `let ... in` should probably be moved above `mkDerivation` for readability.
