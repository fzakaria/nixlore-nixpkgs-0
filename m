From: "kolmodin" <kolmodin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evcc: 0.309.1 -> 0.311.1
Date: Wed, 08 Jul 2026 20:49:06 +0000
Message-ID: <539623.c4919075774@nixpkgs.nixlore.dev>
In-Reply-To: <539623@nixpkgs.nixlore.dev>
References: <539623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539623#issuecomment-4919075774
X-GitHub-Login: kolmodin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I got this error:

```
$ nix-build . -A evcc.tests.evcc
this derivation will be built:
  /nix/store/89q63r4gi1nmlxarcjdnsbhb80c743fy-container-test-run-evcc.drv
error: Cannot build '/nix/store/89q63r4gi1nmlxarcjdnsbhb80c743fy-container-test-run-evcc.drv'.
       Reason: missing system features
       Required features: {kvm, nixos-test, uid-range}
       Available features: {benchmark, big-parallel, nixos-test, uid-range}
```

Also, once you've started `0.311.0`, it changes the local db and `0.309.1` will fail to start.
