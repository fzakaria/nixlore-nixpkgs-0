From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tl-expected: add maintainers evanwporter
Date: Fri, 06 Nov 2026 00:32:45 +0000
Message-ID: <583830.patch.2af390aae177@nixpkgs.nixlore.dev>
In-Reply-To: <583830@nixpkgs.nixlore.dev>
References: <583830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583830/commits/2af390aae17764a79aed0cd0da65b135a885bf2a
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tl/tl-expected/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tl/tl-expected/package.nix b/pkgs/by-name/tl/tl-expected/package.nix
index d982f2b7f3ec..d677c0e38086 100644
--- a/pkgs/by-name/tl/tl-expected/package.nix
+++ b/pkgs/by-name/tl/tl-expected/package.nix
@@ -23,6 +23,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://tl.tartanllama.xyz/en/latest/api/expected.html";
     license = lib.licenses.cc0;
     platforms = lib.platforms.all;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.evanwporter ];
   };
 })
