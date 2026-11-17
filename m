From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_mirth:_rework_output,_add_passthru.test,_0-unst?= =?utf-8?q?able-2026-10-28_=E2=86=92_0-unstable-2026-11-20?=
Date: Tue, 17 Nov 2026 04:16:32 +0000
Message-ID: <585303.c6938131619@nixpkgs.nixlore.dev>
In-Reply-To: <585303@nixpkgs.nixlore.dev>
References: <585303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585303#issuecomment-6938131619
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moved `mirth-unwrapped` to `.mirthc-unwrapped`. In the future if there is a `buildMirthProject`, a real unwrapped could be useful.

```console
$ nix-build -A mirth -A mirth.tests
/nix/store/aww33j2p6lyaj3bxqklav7p2gxwna1ia-mirth-0-unstable-2026-11-16
/nix/store/4qakzqdn0cccrq48nbs7mkwccz4gslzr-mirth-hello-world
```
