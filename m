From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tart: 2.30.6 -> 2.36.0
Date: Tue, 21 Jul 2026 12:24:12 +0000
Message-ID: <543726.r4744491233@nixpkgs.nixlore.dev>
In-Reply-To: <543726@nixpkgs.nixlore.dev>
References: <543726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543726#pullrequestreview-4744491233
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The app doesn't launch:

```
[nix-shell:~/.cache/nixpkgs-review/pr-543726-2]$ failed_results/tart-aarch64-darwin/bin/tart --help
Killed: 9                  failed_results/tart-aarch64-darwin/bin/tart --help

[nix-shell:~/.cache/nixpkgs-review/pr-543726-2]$ failed_results/tart-aarch64-darwin/bin/tart
Killed: 9                  failed_results/tart-aarch64-darwin/bin/tart

[nix-shell:~/.cache/nixpkgs-review/pr-543726-2]$ open failed_results/tart-aarch64-darwin/Applications/tart.app/
The application cannot be opened for an unexpected reason, error=Error Domain=RBSRequestErrorDomain Code=5 "Launch failed." UserInfo={NSLocalizedFailureReason=Launch failed., NSUnderlyingError=0x996c106f0 {Error Domain=NSPOSIXErrorDomain Code=163 "Unknown error: 163" UserInfo={NSLocalizedDescription=Launchd job spawn failed}}}
```
