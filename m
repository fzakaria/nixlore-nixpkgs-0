From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bundler: 2.6.9 -> 2.7.1
Date: Wed, 06 Aug 2025 20:10:37 +0000
Message-ID: <431184.c3161447875@nixpkgs.nixlore.dev>
In-Reply-To: <431184@nixpkgs.nixlore.dev>
References: <431184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431184#issuecomment-3161447875
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Successfully tested by rebasing this branch onto `master` (the `staging` branch triggered too many rebuilds) ✔️

```shell
$ nix build --print-out-paths .#bundler .#ruby.rubygems .#pdk .#puppet .#overcommit
/nix/store/fj0nzgb1nfp22rl3n0cxgh8ijwz0vd3r-bundler-2.7.1
/nix/store/xgk0vc9y5pj8412affi411xbz3xd456f-rubygems-3.7.1
/nix/store/pcb5hjjmarb6gz8jn7mm38bqi7km7bg9-pdk-3.3.0
/nix/store/c25b269wl2vc2zjybpb843gfglyk59j1-puppet-8.6.0
/nix/store/vq353cfgqp52l1672izn33673fn9sksm-overcommit-0.68.0

$ nix run .#bundler -- --version
Bundler version 2.7.1

$ nix run .#overcommit -- --version
.overcommit-wrapped 0.68.0
```

Successfully built bundler, ruby.rubygems, and pdk, puppet, overcommit Ruby packages for testing.
