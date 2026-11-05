From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/6]_h2o:_2.3.0-rolling-2026-10-27_=E2=86=92_2.3.0-r?= =?utf-8?q?olling-2026-11-05?=
Date: Thu, 05 Nov 2026 08:28:26 +0000
Message-ID: <580353.c6653364107@nixpkgs.nixlore.dev>
In-Reply-To: <580353@nixpkgs.nixlore.dev>
References: <580353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580353#issuecomment-6653364107
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ nix-build -A h2o.tests
/nix/store/yvfza5px7zknd68n9r47ka23xdg3r3zy-vm-test-run-h2o-basic
/nix/store/v831q456rpabgbsmfjs5m6m7bjlid2y7-vm-test-run-h2o-mruby
/nix/store/3y89yama8hbli04lyp3v62m8h3swh72v-vm-test-run-h2o-tls-recommendations
```

I really hope they can wrap up these refactors soon ha. History is showing a lot of bounds checking—so at least things are getting safer.
