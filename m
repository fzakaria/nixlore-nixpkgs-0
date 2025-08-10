From: "rake5k" <rake5k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protopedal: init at 2.5
Date: Sun, 10 Aug 2025 18:32:33 +0000
Message-ID: <432559.rc2265392835@nixpkgs.nixlore.dev>
In-Reply-To: <432559.rc2265350853@nixpkgs.nixlore.dev>
References: <432559@nixpkgs.nixlore.dev> <432559.rc2265350853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432559#discussion_r2265392835
X-GitHub-Login: rake5k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protopedal/package.nix b/pkgs/by-name/pr/protopedal/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "protopedal";
> +  version = "2.5";
> +
> +  src = fetchFromGitLab {
> +    owner = "openirseny";
> +    repo = "protopedal";
> +    rev = "release-${version}";

Done.
