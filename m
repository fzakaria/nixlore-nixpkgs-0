From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] phosh: 0.44.1 -> 0.48.0
Date: Thu, 14 Aug 2025 17:27:21 +0000
Message-ID: <433732.rc2277282856@nixpkgs.nixlore.dev>
In-Reply-To: <433732.patch.97c7fb1c7f16@nixpkgs.nixlore.dev>
References: <433732@nixpkgs.nixlore.dev> <433732.patch.97c7fb1c7f16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433732#discussion_r2277282856
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/phosh/phosh-mobile-settings.nix b/pkgs/applications/window-managers/phosh/phosh-mobile-settings.nix
> @@ -1,7 +1,7 @@
>  {
>    lib,
>    stdenv,
> -  fetchFromGitLab,
> +  fetchurl,

Keep `fetchFromGitLab`, please. We strongly prefer to build from sources in a repo vs. downloading a tarball. Building from a repo lets us roll back if needed and is safer from a supply-chain perspective.
