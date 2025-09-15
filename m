From: "claes" <claes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seniorpw: init at 0.8.1
Date: Mon, 15 Sep 2025 17:35:14 +0000
Message-ID: <442983.rc2349677027@nixpkgs.nixlore.dev>
In-Reply-To: <442983.rc2349234222@nixpkgs.nixlore.dev>
References: <442983@nixpkgs.nixlore.dev> <442983.rc2349234222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442983#discussion_r2349677027
X-GitHub-Login: claes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/seniorpw/package.nix b/pkgs/by-name/se/seniorpw/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "seniorpw";
> +  version = "0.8.1";
> +
> +  src = fetchFromGitLab {
> +    owner = "retirement-home";
> +    repo = "seniorpw";
> +    rev = "${version}";

Addressed
