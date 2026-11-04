From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] vscode: 1.142.0 -> 1.144.0
Date: Wed, 04 Nov 2026 14:15:00 +0000
Message-ID: <580502.c6632924385@nixpkgs.nixlore.dev>
In-Reply-To: <580502@nixpkgs.nixlore.dev>
References: <580502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580502#issuecomment-6632924385
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After updating, I get:
```
Running phase: unpackPhase
unpacking source archive /nix/store/nddxnzrjcnlyx5d414506qnq0da0xqb9-VSCode_1.144.0_linux-x64.tar.gz
source root is VSCode-linux-x64
setting SOURCE_DATE_EPOCH to timestamp 1793133762 of file "VSCode-linux-x64/bin/copilot-shim/copilot"
Running phase: patchPhase
rm: cannot remove 'resources/app/node_modules/@vscode/ripgrep/bin/rg': No such file or directory
```
