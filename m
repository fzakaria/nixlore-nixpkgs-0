From: "catuhana" <catuhana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] various: fix incorrect changelogs
Date: Fri, 01 May 2026 14:47:31 +0000
Message-ID: <514921.rc3173624398@nixpkgs.nixlore.dev>
In-Reply-To: <514921.patch.f6798c46c69c@nixpkgs.nixlore.dev>
References: <514921@nixpkgs.nixlore.dev> <514921.patch.f6798c46c69c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514921#discussion_r3173624398
X-GitHub-Login: catuhana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mercurial/package.nix b/pkgs/by-name/me/mercurial/package.nix
> @@ -125,7 +125,7 @@ let
>        description = "Fast, lightweight SCM system for very large distributed projects";
>        homepage = "https://www.mercurial-scm.org";
>        downloadPage = "https://www.mercurial-scm.org/release/";
> -      changelog = "https://wiki.mercurial-scm.org/Release${lib.versions.majorMinor version}";
> +      changelog = "https://mercurial-scm.org/relnotes/7.1";

Version is hard-coded.
