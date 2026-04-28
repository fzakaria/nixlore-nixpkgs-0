From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minimal-bootstrap: shrink bootstrap closure
Date: Tue, 28 Apr 2026 21:46:37 +0000
Message-ID: <513872.c4339324962@nixpkgs.nixlore.dev>
In-Reply-To: <513872@nixpkgs.nixlore.dev>
References: <513872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513872#issuecomment-4339324962
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least for me this broke `pkgsi686Linux.minimal-bootstrap.coreutils-musl` build on `tmpfs` as:

```
+ rm -rf /nix/store/24jjs5dq88rlpw9wx4h5dzlx8wsqp72f-bootstrap-coreutils-musl-9.10/share/info /nix/store/24jjs5dq88rlpw9wx4h5dzlx8wsqp72f-bootstrap-coreutils-musl-9.10/share/man
rm: `/nix/store/24jjs5dq88rlpw9wx4h5dzlx8wsqp72f-bootstrap-coreutils-musl-9.10/share/man' changed dev/ino
```
