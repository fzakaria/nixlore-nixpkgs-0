From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: fix superfluous use of pname
Date: Mon, 15 Sep 2025 22:01:05 +0000
Message-ID: <441345.rc2350217394@nixpkgs.nixlore.dev>
In-Reply-To: <441345.patch.693d7a42d39c@nixpkgs.nixlore.dev>
References: <441345@nixpkgs.nixlore.dev> <441345.patch.693d7a42d39c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441345#discussion_r2350217394
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/vite/default.nix b/pkgs/applications/science/misc/vite/default.nix
> @@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
>    src = fetchFromGitLab {
>      domain = "gitlab.inria.fr";
>      owner = "solverstack";
> -    repo = pname;
> +    repo = "vite";

I think the `rec` for this one can be removed now.
