From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drafting-mono: init at 1.1-unstable-2024-06-04
Date: Fri, 29 Aug 2025 11:50:29 +0000
Message-ID: <438125.rc2309962659@nixpkgs.nixlore.dev>
In-Reply-To: <438125.patch.978649eac28c@nixpkgs.nixlore.dev>
References: <438125@nixpkgs.nixlore.dev> <438125.patch.978649eac28c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438125#discussion_r2309962659
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/drafting-mono/package.nix b/pkgs/by-name/dr/drafting-mono/package.nix
> @@ -0,0 +1,33 @@
> +{
> +  lib,
> +  stdenvNoCC,
> +  fetchFromGitHub,
> +}:
> +stdenvNoCC.mkDerivation {
> +  pname = "drafting-mono";
> +  version = "1.1";

Since the commit is not the one with the version bump, you should use `1.1-unstable-YYYY-MM-DD` format (set to the date of the commit you're using)
