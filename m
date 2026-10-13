From: "Letgamer" <Letgamer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python3Packages.graphite-web:_1.1.10-unstable-2?= =?utf-8?q?025-02-24_->_1.1.10-un=E2=80=A6?=
Date: Tue, 13 Oct 2026 20:46:31 +0000
Message-ID: <572826.c6154866410@nixpkgs.nixlore.dev>
In-Reply-To: <572826@nixpkgs.nixlore.dev>
References: <572826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572826#issuecomment-6154866410
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python313Packages.graphite-web is still failing. I am not able to debug/fix this as I have no darwin machine

```
> Ran 944 tests in 8.198s
>
> OK (skipped=4, expected failures=1)
> Destroying test database for alias 'default'...
> Removed temporary directory: /nix/build/nix-3695-1890196019/graphite-test-pbfix16y
> /nix/build/nix-3695-1890196019/source
> /nix/store/iv6ys762092i31xwsa07mw40hbp4vba5-stdenv-darwin/setup: line 272: kill: (5297) - No such process

```
