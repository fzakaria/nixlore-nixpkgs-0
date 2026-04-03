From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl3-mixer: init at 3.2.0
Date: Fri, 03 Apr 2026 07:09:39 +0000
Message-ID: <506227.rc3031752416@nixpkgs.nixlore.dev>
In-Reply-To: <506227.patch.02319d1bf3a5@nixpkgs.nixlore.dev>
References: <506227@nixpkgs.nixlore.dev> <506227.patch.02319d1bf3a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506227#discussion_r3031752416
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdl3-mixer/package.nix b/pkgs/by-name/sd/sdl3-mixer/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
> +  };
> +
> +  meta = {
> +    description = "SDL audio mixer library for SDL3";
> +    homepage = "https://github.com/libsdl-org/SDL_mixer";
> +    changelog = "https://github.com/libsdl-org/SDL_mixer/releases/tag/release-${finalAttrs.version}";
> +    license = lib.licenses.zlib;

The PR description template is left essentially empty. Please add a short summary of the change (new package addition) and link to the upstream release notes/changelog for SDL3_mixer 3.2.0 so reviewers can quickly assess potential breaking changes.
