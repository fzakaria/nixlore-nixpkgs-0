From: "ivalery111" <ivalery111@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysrepo: init at 3.7.11
Date: Sun, 08 Mar 2026 20:57:50 +0000
Message-ID: <460480.rc2902411987@nixpkgs.nixlore.dev>
In-Reply-To: <460480.rc2525056776@nixpkgs.nixlore.dev>
References: <460480@nixpkgs.nixlore.dev> <460480.rc2525056776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460480#discussion_r2902411987
X-GitHub-Login: ivalery111
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/sysrepo/package.nix b/pkgs/by-name/sy/sysrepo/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "sysrepo";
> +  version = "3.7.11";
> +
> +  src = fetchFromGitHub {
> +    owner = "sysrepo";
> +    repo = "sysrepo";
> +    rev = "v${version}";

Done.
