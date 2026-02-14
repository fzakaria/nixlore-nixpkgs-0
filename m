From: "TheNarratorsFrevor" <TheNarratorsFrevor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_nvidia-x11:_fix_nvidia-open_build_on_linux_6.19?= =?utf-8?q?_based_on_the_CachyOS_=E2=80=A6?=
Date: Sat, 14 Feb 2026 22:12:07 +0000
Message-ID: <490123.c3902642816@nixpkgs.nixlore.dev>
In-Reply-To: <490123@nixpkgs.nixlore.dev>
References: <490123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490123#issuecomment-3902642816
X-GitHub-Login: TheNarratorsFrevor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello! i pushed a new commit, now EVERYTHING builds.

```
nix build -L \
  .#legacyPackages.x86_64-linux.linuxKernel.packages.linux_6_19.nvidiaPackages.production \
  .#legacyPackages.x86_64-linux.linuxKernel.packages.linux_6_19.nvidiaPackages.production.open \
  .#legacyPackages.x86_64-linux.linuxKernel.packages.linux_6_19.nvidiaPackages.latest \
  .#legacyPackages.x86_64-linux.linuxKernel.packages.linux_6_19.nvidiaPackages.latest.open \
  .#legacyPackages.x86_64-linux.linuxKernel.packages.linux_6_19.nvidiaPackages.beta \
  .#legacyPackages.x86_64-linux.linuxKernel.packages.linux_6_19.nvidiaPackages.beta.open --impure
```
