From: "toelke" <toelke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] okapi-ed: init at 0.4.1
Date: Tue, 14 Apr 2026 17:03:06 +0000
Message-ID: <505206.rc3081150620@nixpkgs.nixlore.dev>
In-Reply-To: <505206.rc3080466950@nixpkgs.nixlore.dev>
References: <505206@nixpkgs.nixlore.dev> <505206.rc3080466950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505206#discussion_r3081150620
X-GitHub-Login: toelke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ok/okapi-ed/package.nix b/pkgs/by-name/ok/okapi-ed/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  lib,
> +  fetchFromGitHub,
> +  makeBinaryWrapper,
> +  ripgrep,
> +  rustPlatform,
> +}:
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  __structuredAttrs = true;

I changed `pname` to "okapi-ed", but that asks for `__structuredAttrs` again: https://github.com/NixOS/nixpkgs/actions/runs/24412129749/job/71311564303?pr=505206
