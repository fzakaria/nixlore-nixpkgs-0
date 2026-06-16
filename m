From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] alps: 2022-10-18 -> 1
Date: Tue, 16 Jun 2026 06:46:47 +0000
Message-ID: <529858.c4715742958@nixpkgs.nixlore.dev>
In-Reply-To: <529858@nixpkgs.nixlore.dev>
References: <529858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529858#issuecomment-4715742958
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Log output from `aarch64-linux` build:

```
error: Cannot build '/nix/store/lnp8b1rvds6qh468x1g45qc80znw3kb1-vm-test-run-alps.drv'.
       Reason: missing system features
       Required features: {kvm, nixos-test}
       Available features: {benchmark, big-parallel, nixos-test, uid-range}
error: Cannot build '/nix/store/nb3y102z1dic500x2pbqmbdqn4h0l87l-review-shell.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/ak4q69p4wl4prm9b2hm2ia45g0b6w0c9-review-shell
error: Build failed due to failed dependency
1 package failed to build:
alps.tests.alps

got build log for '/nix/store/71icmrh145yxy04bzh0z8avaz03mv3cq-alps-1.drv^*' from 'daemon'
error: build log of '/nix/store/lnp8b1rvds6qh468x1g45qc80znw3kb1-vm-test-run-alps.drv^*' is not available

```

@Prince213 , are you able to check [this](https://github.com/Prince213/nixpkgs-review-gha/actions/runs/27253889802/job/80483970254#step:6:1887) ?
