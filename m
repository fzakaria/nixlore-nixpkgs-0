From: "Aleksi Hannula" <ahannula4+nixgit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/18] TODO: do we need --enable-static?
Date: Wed, 25 Feb 2026 18:19:02 +0000
Message-ID: <494106.patch.935f949c229a@nixpkgs.nixlore.dev>
In-Reply-To: <494106@nixpkgs.nixlore.dev>
References: <494106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494106/commits/935f949c229abdde98347416a9542d3742bc39d2
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/minimal-bootstrap/gcc/10.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gcc/10.nix b/pkgs/os-specific/linux/minimal-bootstrap/gcc/10.nix
index b9248f6e08aa..b077ffc052ec 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/gcc/10.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gcc/10.nix
@@ -135,6 +135,7 @@ bash.runCommand "${pname}-${version}"
       --with-sysroot=${musl} \
       --enable-languages=c,c++ \
       --enable-checking=release \
+      --enable-static \
       --disable-serial-configure \
       --disable-analyzer \
       --disable-bootstrap \
