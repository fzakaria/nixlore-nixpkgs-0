From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] Fix build of different packages with gcc-15
Date: Mon, 18 Aug 2025 12:56:44 +0000
Message-ID: <434728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434728
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The most breaking change of C23 (default in gcc-15) is [function declaration without parameters](https://gcc.gnu.org/gcc-15/porting_to.html#c23-fn-decls-without-parameters).

When patching is easy, I do it; when it is hard, I leave it to upstream and just switch back to `-std=gnuc17`.

I didn't contact any of upstreams, I assume they are well-aware of gcc-15 release.

@Ma27 @trofi Please, take a look

---
GitHub: https://github.com/NixOS/nixpkgs/pull/434728
base-commit: cb35c5fcf9b04a7149cb67b7326a73dda39ba8d6
