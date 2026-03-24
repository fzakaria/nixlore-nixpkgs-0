From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/15] ci/OWNERS: add radicle fetchers
Date: Tue, 24 Mar 2026 12:05:58 +0000
Message-ID: <503028.patch.6d380de67b44@nixpkgs.nixlore.dev>
In-Reply-To: <503028@nixpkgs.nixlore.dev>
References: <503028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503028/commits/6d380de67b4422a9a1bb1780ff56eea6c12385de
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/OWNERS | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/ci/OWNERS b/ci/OWNERS
index 695c91aa1af0..052135bf6a68 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -519,3 +519,7 @@ pkgs/by-name/wa/warp-terminal/  @emilytrau @imadnyc @FlameFlag @johnrtitor
 /pkgs/build-support/build-nim-package.nix @NixOS/nim
 /pkgs/build-support/build-nim-sbom.nix    @NixOS/nim
 /pkgs/top-level/nim-overrides.nix         @NixOS/nim
+
+# Radicle
+/pkgs/build-support/fetchradicle/      @NixOS/radicle
+/pkgs/build-support/fetchradiclepatch/ @NixOS/radicle
