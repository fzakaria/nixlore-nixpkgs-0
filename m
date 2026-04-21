From: "kivikakk" <kivikakk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab-duo: 8.67.0 -> 8.89.0
Date: Tue, 21 Apr 2026 12:52:33 +0000
Message-ID: <511943.rc3117532415@nixpkgs.nixlore.dev>
In-Reply-To: <511943.patch.5f81b6ee96ab@nixpkgs.nixlore.dev>
References: <511943@nixpkgs.nixlore.dev> <511943.patch.5f81b6ee96ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511943#discussion_r3117532415
X-GitHub-Login: kivikakk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitlab-duo/package.nix b/pkgs/by-name/gi/gitlab-duo/package.nix

```suggestion
```

Removing this line will let Darwin builds happen again; tested as working locally. (No idea if the suggestion feature will actually work as it "should" on this line.)

```console
…
===> Starting CLI compilation process (all targets)
===> Creating empty directory: ./bin
===> Building for target: bun-darwin-arm64
  [75ms]  minify  -10.60 MB (estimate)
  [42ms]  bundle  2942 modules
 [193ms] compile  ./bin/duo-darwin-arm64
===> Successfully built: ./bin/duo-darwin-arm64
===> All builds completed successfully!
Finished npmBuildHook
Running phase: installPhase
Running phase: fixupPhase
checking for references to /nix/var/nix/builds/nix-1963-1382170479/ in /nix/store/1nwx317ig7b8irgxwknq5rk0a8wmj1dw-gitlab-duo-8.89.0...
patching script interpreter paths in /nix/store/1nwx317ig7b8irgxwknq5rk0a8wmj1dw-gitlab-duo-8.89.0
Running phase: installCheckPhase
Executing versionCheckPhase
Successfully managed to find version 8.89.0 in the output of the command /nix/store/1nwx317ig7b8irgxwknq5rk0a8wmj1dw-gitlab-duo-8.89.0/bin/duo --version
8.89.0
Finished versionCheckPhase
no Makefile or custom installCheckPhase, doing nothing
/nix/store/1nwx317ig7b8irgxwknq5rk0a8wmj1dw-gitlab-duo-8.89.0
$
```
