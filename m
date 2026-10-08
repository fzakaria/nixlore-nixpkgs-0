From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libuv: 1.52.1 -> 1.53.0
Date: Thu, 08 Oct 2026 06:28:46 +0000
Message-ID: <567464.c6053859630@nixpkgs.nixlore.dev>
In-Reply-To: <567464@nixpkgs.nixlore.dev>
References: <567464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567464#issuecomment-6053859630
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgsi686Linux.libuv` fails the `sizeof` tests on `staging` as:

```
$ nix build --no-link -f. pkgsi686Linux.libuv
...
not ok 298 - sizeof
# exit code 134
# Output from process `sizeof`:
# Assertion failed in test/test-sizeof.c on line 881: `sizeof(uv_timespec64_t) == (16)` (12 == 16)
```
