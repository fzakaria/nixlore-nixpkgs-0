From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] om: init at 0.1.6
Date: Fri, 08 May 2026 23:05:20 +0000
Message-ID: <518126.rc3211802471@nixpkgs.nixlore.dev>
In-Reply-To: <518126.patch.e96c431da623@nixpkgs.nixlore.dev>
References: <518126@nixpkgs.nixlore.dev> <518126.patch.e96c431da623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518126#discussion_r3211802471
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/om/om/package.nix b/pkgs/by-name/om/om/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    hash = "sha256-hlGwpvEG0W6BwtdYkkz9I3BKO875B2+z0JYlVEw+OAc=";
> +  };
> +
> +  cargoHash = "sha256-pO139mVjFAi0NgiUqpJM+hG99uxGFBD6rU+X8kflrh4=";
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +    tests.version = testers.testVersion { package = om; };

versionCheckHook is mostly preferred nowadays https://github.com/NixOS/nixpkgs/blob/master/doc/hooks/versionCheckHook.section.md
