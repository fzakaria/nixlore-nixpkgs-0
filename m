From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] typescript: 5.9.3 -> 7.0.2
Date: Wed, 02 Sep 2026 19:06:15 +0000
Message-ID: <558890.rc3917670895@nixpkgs.nixlore.dev>
In-Reply-To: <558890.patch.fb0d03977c62@nixpkgs.nixlore.dev>
References: <558890@nixpkgs.nixlore.dev> <558890.patch.fb0d03977c62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558890#discussion_r3917670895
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typescript_7/package.nix b/pkgs/by-name/ty/typescript_7/package.nix
> @@ -1,48 +1,94 @@
> [...]
> -buildNpmPackage (finalAttrs: {
> +let
> +  buildGoModule = buildGo126Module;
> +in
> +buildGoModule (finalAttrs: {
>    pname = "typescript";
> -  version = "5.9.3";
> +  version = "7.0.2";

According to the nixpkgs-review results, this is a breaking change.
I understand we also need to update the release notes.

https://github.com/NixOS/nixpkgs/blob/d6c1449bf05eeae0c455c3c6e3e9f0ab4285d8b1/CONTRIBUTING.md?plain=1#L576-L577
