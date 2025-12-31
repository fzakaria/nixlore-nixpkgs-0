From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ppx_regexp: init at 0.5.1
Date: Wed, 31 Dec 2025 13:42:14 +0000
Message-ID: <474701.rc2655422142@nixpkgs.nixlore.dev>
In-Reply-To: <474701.patch.d81ef68747dc@nixpkgs.nixlore.dev>
References: <474701@nixpkgs.nixlore.dev> <474701.patch.d81ef68747dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474701#discussion_r2655422142
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ppx_regexp/default.nix b/pkgs/development/ocaml-modules/ppx_regexp/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +      repo = "ppx_regexp";
> +      tag = "v${finalAttrs.version}";
> +      hash = "sha256-Yfh0v9Cobc9Kd+wLiBX1Mithc2hwQmoIwlelAyiVTXo=";
> +    };
> +    patches = [
> +      (fetchpatch {
> +        url = "https://github.com/paurkedal/ppx_regexp/commit/2a629ef9a3ea30c31228c17d0f85e9b9ca65e7e7.patch";
> +        hash = "sha256-B3j2uzSXSdiQ7JbQdo98YWFwbpmSdcbmMpyFHaYfP3U=";

This patch does not seem needed.
