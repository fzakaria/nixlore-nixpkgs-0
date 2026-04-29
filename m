From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] various: update changelogs (trivial cases)
Date: Wed, 29 Apr 2026 00:56:12 +0000
Message-ID: <514568.rc3158061886@nixpkgs.nixlore.dev>
In-Reply-To: <514568.r4193471878@nixpkgs.nixlore.dev>
References: <514568@nixpkgs.nixlore.dev> <514568.r4193471878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514568#discussion_r3158061886
X-GitHub-Login: figsoda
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

```suggestion
      changelog = "https://mercurial-scm.org/relnotes/${lib.versions.majorMinor version}";
```
