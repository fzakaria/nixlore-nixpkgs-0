From: "yanganto" <yanganto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx5-array: 1.0.2 -> 1.0.3
Date: Fri, 23 Oct 2026 14:55:11 +0000
Message-ID: <577670.c6367783172@nixpkgs.nixlore.dev>
In-Reply-To: <577670@nixpkgs.nixlore.dev>
References: <577670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577670#issuecomment-6367783172
X-GitHub-Login: yanganto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM

There is no 
`ls -la /nix/store/n0da62jbzs2iqm1s67cpryiq6zny0snk-fcitx5-array-1.0.3/bin` as the PR description said.


It is a lib, and it built as 
`/nix/store/n0da62jbzs2iqm1s67cpryiq6zny0snk-fcitx5-array-1.0.3/lib/fcitx5/array.so`

* This update is on the input combination database not on the code itself
* After this update, the array user can use `hg`+ numbers for symbols
  * hg1 common symbols
  * hg2 key symbols
  * hg8 CJK chars
  * hg9 CJK stokes
  * hg0 CJK roots
