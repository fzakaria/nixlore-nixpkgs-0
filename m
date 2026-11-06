From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_h2o:_remove_withVendoredCACert;_2.3.0-rolling-2?= =?utf-8?q?026-11-05_=E2=86=92_2.3.0-rolling-2026-11-06?=
Date: Fri, 06 Nov 2026 16:14:50 +0000
Message-ID: <583917.c6689557132@nixpkgs.nixlore.dev>
In-Reply-To: <583917@nixpkgs.nixlore.dev>
References: <583917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583917#issuecomment-6689557132
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ uname -srmn
Linux manju 7.2.15 x86_64
$ nix-build --no-out-link -A h2o -A h2o.tests
/nix/store/xzna4xrd87mbr5b838zvjz3cwfi123d8-h2o-2.3.0-rolling-2026-11-06
/nix/store/1w48gprf95ldmk0sg2cp0cjisbfkq1lm-vm-test-run-h2o-basic
/nix/store/ljywdip3czl801m0fap2w15kkymk7s8q-vm-test-run-h2o-mruby
/nix/store/8a17yvxhx3fl89kl9rfwc3jh4v86jxy1-vm-test-run-h2o-tls-recommendations
```

All my stuff ran generally? What do you mean the postBuild doesn’t run?
