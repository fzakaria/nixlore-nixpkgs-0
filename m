From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] licomp-toolkit: init at 0.5.20
Date: Mon, 08 Jun 2026 13:45:39 +0000
Message-ID: <529429.c4649611826@nixpkgs.nixlore.dev>
In-Reply-To: <529429@nixpkgs.nixlore.dev>
References: <529429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529429#issuecomment-4649611826
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin build errors are from [dependency failures](https://github.com/eljamm/nixpkgs-review-gha/actions/runs/27141084190/job/80106207239#step:6:3632):
```
error: Cannot build '/nix/store/dryx1pscyn48xr0v7bnq37lnqh2fhdip-python3.14-licomp-toolkit-0.5.20.drv'.
       Reason: 2 dependencies failed.
       Output paths:
         /nix/store/01fkpnjr0pw82h6zhjpq71f73dkhc1yz-python3.14-licomp-toolkit-0.5.20
         /nix/store/k12f3v9xf3f1f879k4iavri3kzjswqgf-python3.14-licomp-toolkit-0.5.20-dist
error: Build failed due to failed dependency
error: Cannot build '/nix/store/crpww12grwll133w9q33s5amcmk37x2i-env.drv'.
       Reason: 6 dependencies failed.
       Output paths:
         /nix/store/alm74wz4q1vgg5nz0cskqzrwl8caz47y-env
error: Build failed due to failed dependency
error: Cannot build '/nix/store/r2hxfwjqpyz7fz5zr24gnn909szxakl5-review-shell.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/azx0w7dgqn7kmmrhdba16q30mdsx622c-review-shell
error: Build failed due to failed dependency
12 packages failed to build:
foss-flame foss-flame.dist licomp-toolkit licomp-toolkit.dist python313Packages.licomp-oslc-handbook python313Packages.licomp-oslc-handbook.dist python314Packages.foss-flame python314Packages.foss-flame.dist python314Packages.licomp-oslc-handbook python314Packages.licomp-oslc-handbook.dist python314Packages.licomp-toolkit python314Packages.licomp-toolkit.dist
```
