From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gefyra: 2.5.10 -> 2.5.11
Date: Tue, 08 Dec 2026 17:13:36 +0000
Message-ID: <599494.patch.b56d033f85e5@nixpkgs.nixlore.dev>
In-Reply-To: <599494@nixpkgs.nixlore.dev>
References: <599494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599494/commits/b56d033f85e5f610ee69faea3b9a8df79ff47a9b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gefyra/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/gefyra/package.nix b/pkgs/by-name/ge/gefyra/package.nix
index 6dc9af6eea38..f6aaad1f536a 100644
--- a/pkgs/by-name/ge/gefyra/package.nix
+++ b/pkgs/by-name/ge/gefyra/package.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gefyra";
-  version = "2.5.10";
+  version = "2.5.11";
 
   src = fetchzip {
     url = "https://github.com/gefyrahq/gefyra/releases/download/${finalAttrs.version}/gefyra-${finalAttrs.version}-linux-amd64.zip";
-    hash = "sha256-Q2/JNjiolyb2CLgRd5jYjvbYEurEQ5uQcxxhoRfcFwM=";
+    hash = "sha256-sXrTRv5KsfKQfPxihURv+jinmZg/GBjdMA8dVKr9dzk=";
     stripRoot = false;
   };
 
