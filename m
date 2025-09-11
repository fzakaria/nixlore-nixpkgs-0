From: "AiyionPrime" <AiyionPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uradvd: init at 0-unstable-2025-08-16
Date: Thu, 11 Sep 2025 11:52:03 +0000
Message-ID: <441481.rc2340433075@nixpkgs.nixlore.dev>
In-Reply-To: <441481.rc2338771447@nixpkgs.nixlore.dev>
References: <441481@nixpkgs.nixlore.dev> <441481.rc2338771447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441481#discussion_r2340433075
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ur/uradvd/package.nix b/pkgs/by-name/ur/uradvd/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "uradvd";
> +  version = "0-unstable-2025-08-16";
> +
> +  src = fetchFromGitHub {
> +    owner = "freifunk-gluon";
> +    repo = pname;

resolved in 6c6bc1bd9d5f1f8a30dcb5a07ada478da71d2954
