From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] jetbrains: idea-oss, pycharm-oss: 2025.1.1.1 -> 2025.3.1
Date: Sun, 21 Dec 2025 23:19:44 +0000
Message-ID: <470774.c3679680949@nixpkgs.nixlore.dev>
In-Reply-To: <470774@nixpkgs.nixlore.dev>
References: <470774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470774#issuecomment-3679680949
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried running nixpkgs-review locally, which also failed.

The build logs for the failing packages are _empty_:
- [jetbrains.idea-oss-x86_64-linux.log](https://github.com/user-attachments/files/24281751/jetbrains.idea-oss-x86_64-linux.log)
- [jetbrains.pycharm-oss-x86_64-linux.log](https://github.com/user-attachments/files/24281752/jetbrains.pycharm-oss-x86_64-linux.log)

Build output was:

Build output
```
$ nix build --file /nix/store/w4z74n3ms3dvkzfi3aym8qmdf9phdq8h-nixpkgs-review-3.5.1/lib/python3.13/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path 'nixpkgs=/home/matt/.cache/nixpkgs-review/pr-470774-1/nixpkgs nixpkgs-overlays=/tmp/tmph73ymdfx' --extra-experimental-features 'nix-command no-url-literals' --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed --argstr local-system x86_64-linux --argstr nixpkgs-path /home/matt/.cache/nixpkgs-review/pr-470774-1/nixpkgs --argstr nixpkgs-config-path /tmp/tmp5i_kv0vx.nix --argstr attrs-path /home/matt/.cache/nixpkgs-review/pr-470774-1/attrs.nix
error: Cannot build '/nix/store/7r3hl6qbcwlgg1dhf7qbppcjsskdf471-jps-bootstrap-repository.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/19rigv7qs7c1m2a8w1440ps7sd9l7ay7-jps-bootstrap-repository
       Last 6 log lines:
       > Buildfile: /nix/store/qnqh41kdibicrivivrghdmwjlna635s3-source/platform/jps-bootstrap/jps-bootstrap-classpath.xml
       >
       > BUILD FAILED
       > /nix/store/qnqh41kdibicrivivrghdmwjlna635s3-source/platform/jps-bootstrap/jps-bootstrap-classpath.xml:18: Directory /build/tmp creation was not successful for an unknown reason
       >
       > Total time: 0 seconds
       For full logs, run:
         nix log /nix/store/7r3hl6qbcwlgg1dhf7qbppcjsskdf471-jps-bootstrap-repository.drv
error: Cannot build '/nix/store/8y6jb3rac50pdzi3h30hzcnah2cj9nz8-jps-bootstrap-253.28294.334.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/3a8fzyrjyz7mm4rpycs93bvnldy3b4yj-jps-bootstrap-253.28294.334
error: Cannot build '/nix/store/9vfl3hrp7mbkrlrjshw5xxhf7dizl68k-idea-oss-2025.3.tar.gz.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/4gyw0szc59i04gg7yxlg0lqjw8in7zip-idea-oss-2025.3.tar.gz
error: Cannot build '/nix/store/qgh1ladf8fm6b13k9bx0aaj50hf5vnay-idea-oss-2025.3.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/cxgwbnvalglzx9k03hv1s4s08ladbc88-idea-oss-2025.3
error: Cannot build '/nix/store/8chqfd5zngf3iz3w2kgf9hdyqz5mny3y-jps-bootstrap-repository.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/19rigv7qs7c1m2a8w1440ps7sd9l7ay7-jps-bootstrap-repository
       Last 6 log lines:
       > Buildfile: /nix/store/nihhv0i5i3ca24igdj2wz2hg1jc72b7f-source/platform/jps-bootstrap/jps-bootstrap-classpath.xml
       >
       > BUILD FAILED
       > /nix/store/nihhv0i5i3ca24igdj2wz2hg1jc72b7f-source/platform/jps-bootstrap/jps-bootstrap-classpath.xml:18: Directory /build/tmp creation was not successful for an unknown reason
       >
       > Total time: 0 seconds
       For full logs, run:
         nix log /nix/store/8chqfd5zngf3iz3w2kgf9hdyqz5mny3y-jps-bootstrap-repository.drv
error: Cannot build '/nix/store/wiwycfkrwga7xng115vp0rbk74ca6kj9-jps-bootstrap-253.28294.336.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/sa8fjf34rs31980hlzh478zrjs217irq-jps-bootstrap-253.28294.336
error: Cannot build '/nix/store/3ldzsii5ahl92fcqd7izs18m40iabj95-pycharm-oss-2025.3.tar.gz.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/zhaj6saa2wrzc3cjllcmps1pv1bcsqj7-pycharm-oss-2025.3.tar.gz
error: Cannot build '/nix/store/x9lia6lcz4j1a9d4wxg7jw2sr2g54ffh-pycharm-oss-2025.3.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/pk5l7ikgi56m94kp9bhndhjz5c4jbjcc-pycharm-oss-2025.3
error: Cannot build '/nix/store/zzlgj4fk0jyz8hz5j4yv3ay1mpj6mc98-review-shell.drv'.
       Reason: 2 dependencies failed.
       Output paths:
         /nix/store/yil8dw50z552vyl8rxf1f4f7nz02n27j-review-shell
```
Interesting failure mode for the failing dependency (jps-bootstrap-repository):
```
$ nix log /nix/store/8chqfd5zngf3iz3w2kgf9hdyqz5mny3y-jps-bootstrap-repository.drv
Buildfile: /nix/store/nihhv0i5i3ca24igdj2wz2hg1jc72b7f-source/platform/jps-bootstrap/jps-bootstrap-classpath.xml

BUILD FAILED
/nix/store/nihhv0i5i3ca24igdj2wz2hg1jc72b7f-source/platform/jps-bootstrap/jps-bootstrap-classpath.xml:18: Directory /build/tmp creation was not successful for an unknown reason

Total time: 0 seconds

$ nix log /nix/store/7r3hl6qbcwlgg1dhf7qbppcjsskdf471-jps-bootstrap-repository.drv
Buildfile: /nix/store/qnqh41kdibicrivivrghdmwjlna635s3-source/platform/jps-bootstrap/jps-bootstrap-classpath.xml

BUILD FAILED
/nix/store/qnqh41kdibicrivivrghdmwjlna635s3-source/platform/jps-bootstrap/jps-bootstrap-classpath.xml:18: Directory /build/tmp creation was not successful for an unknown reason

Total time: 0 seconds
```
> Directory /build/tmp creation was not successful for an unknown reason

🤔

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 470774`
Commit: `5f93b2ce0d870cda557cfae7fa383bfb90951ae2`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- jetbrains.idea-oss
- jetbrains.pycharm-oss

  :white_check_mark: 13 packages built:

- jetbrains.clion
- jetbrains.datagrip
- jetbrains.dataspell
- jetbrains.gateway
- jetbrains.goland
- jetbrains.idea
- jetbrains.mps
- jetbrains.phpstorm
- jetbrains.pycharm
- jetbrains.rider
- jetbrains.ruby-mine
- jetbrains.rust-rover
- jetbrains.webstorm
