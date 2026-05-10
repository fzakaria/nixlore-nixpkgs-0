From: "Ra77a3l3-jar" <Ra77a3l3-jar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgit: init at 1.1.3
Date: Sun, 10 May 2026 12:24:10 +0000
Message-ID: <518355.rc3214838420@nixpkgs.nixlore.dev>
In-Reply-To: <518355.rc3213354584@nixpkgs.nixlore.dev>
References: <518355@nixpkgs.nixlore.dev> <518355.rc3213354584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518355#discussion_r3214838420
X-GitHub-Login: Ra77a3l3-jar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pk/pkgit/package.nix b/pkgs/by-name/pk/pkgit/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  pname = "pkgit";
> +  version = "unstable-2025-11-03";
> +
> +  src = fetchFromGitHub {
> +    owner = "dacctal";
> +    repo = "pkgit";
> +    rev = "71a8f694c860b2c5a47fe2969d7ab0c0eed48252";

i have changed to tag, thank you did not know about this option.
