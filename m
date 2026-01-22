From: "eskytthe" <eskytthe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Containerd: fix go124 symlink resolution
Date: Thu, 22 Jan 2026 17:37:04 +0000
Message-ID: <482748.c3785749969@nixpkgs.nixlore.dev>
In-Reply-To: <482748@nixpkgs.nixlore.dev>
References: <482748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482748#issuecomment-3785749969
X-GitHub-Login: eskytthe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Output form `nixpkgs-review` :

``` 
Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/482748
--------- Report for 'x86_64-linux' ---------
2 packages failed to build:
docker_25 docker_28

25 packages built:
airlift airlift.dist charliecloud containerd containerd.doc containerd.man copacetic devcontainer docker docker-gc docker-language-server docker-sbom docker-vackup flintlock fn-cli gefyra nixpkgs-manual nomad-driver-containerd pipework python313Packages.jupyter-repo2docker python313Packages.jupyter-repo2docker.dist python314Packages.jupyter-repo2docker python314Packages.jupyter-repo2docker.dist tests.devShellTools.nixos wrkflw

Logs can be found under:
/home/ers/.cache/nixpkgs-review/pr-482748/logs

error: build log of '/nix/store/fdp2s5755wml8bqqmra81hv1n84ima6d-docker-28.5.2.drv^*' is not available
error: build log of '/nix/store/r0nn4ijxksfpg700pwsd4kas7lf2xdj6-docker-25.0.13.drv^*' is not available
error: build log of '/nix/store/ica63xfa1zqmp08m9dx6zjc9r4g7ny2f-containerd-2.2.1.drv^*' is not available
error: build log of '/nix/store/ica63xfa1zqmp08m9dx6zjc9r4g7ny2f-containerd-2.2.1.drv^*' is not available
error: build log of '/nix/store/cxigf3sfnjcn6shknr64fvg55285na69-docker-28.5.2' is not available
error: build log of '/nix/store/mblyb3hjfd0xvrkds2lsnhs93j915ghk-docker-25.0.13' is not available
error: build log of '/nix/store/ica63xfa1zqmp08m9dx6zjc9r4g7ny2f-containerd-2.2.1.drv^*' is not available
$ /nix/store/h61v9ad1mjz392vm8ki2si1iyinda69f-nix-2.31.2+2/bin/nix-shell --argstr local-system x86_64-linux --argstr nixpkgs-path /home/ers/.cache/nixpkgs-review/pr-482748/nixpkgs --argstr nixpkgs-config-path /tmp/tmp794ogoao.nix --argstr attrs-path /home/ers/.cache/nixpkgs-review/pr-482748/attrs.nix --nix-path 'nixpkgs=/home/ers/.cache/nixpkgs-review/pr-482748/nixpkgs nixpkgs-overlays=/tmp/tmp2eypws41' /nix/store/d61z39b7bh0mbqqfsd0nwd7hchfblka6-nixpkgs-review-3.6.0/lib/python3.13/site-packages/nixpkgs_review/nix/review-shell.nix

```
