From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] various: fix incorrect changelogs
Date: Fri, 01 May 2026 15:06:36 +0000
Message-ID: <514921.rc3173710113@nixpkgs.nixlore.dev>
In-Reply-To: <514921.rc3173624398@nixpkgs.nixlore.dev>
References: <514921@nixpkgs.nixlore.dev> <514921.rc3173624398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514921#discussion_r3173710113
X-GitHub-Login: Sigmanificient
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

yes i am aware of that. this is draft that uses cherry-picked commits to split a previous pr.
