From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ty: 0.0.115 -> 1.1.0
Date: Tue, 01 Dec 2026 18:03:42 +0000
Message-ID: <596203.c7320341282@nixpkgs.nixlore.dev>
In-Reply-To: <596203@nixpkgs.nixlore.dev>
References: <596203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596203#issuecomment-7320341282
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building `pkgs.ty.passthru.tests` fails with:
```
error: Cannot build '/nix/store/3zn02fbd00dwignp17wfabqgbnc2d079-container-test-run-simple-container.drv'.
       Reason: missing system features
       Required features: {nixos-test, uid-range}
       Available features: {benchmark, big-parallel, kvm, nixos-test}
error: build of '/nix/store/0z712mya2ps1nspynczk4xzyi2hfqpif-vm-test-run-Test-that-basic-tests-work-when-busybox-is-installed.drv', '/nix/store/3zn02fbd00dwignp17wfabqgbnc2d079-container-test-run-simple-container.drv' failed
```

Where do I add the missing feature? Doesn't look like it belongs into `nixos/tests/simple-container.nix`.
Do I add it into `pkgs/by-name/ty/ty/package.nix`?
