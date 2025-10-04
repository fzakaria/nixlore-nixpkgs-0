From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [25.05] hiawatha: mark vulnerable
Date: Sat, 04 Oct 2025 21:19:38 +0000
Message-ID: <448636.patch.e97c02b9dc98@nixpkgs.nixlore.dev>
In-Reply-To: <448636@nixpkgs.nixlore.dev>
References: <448636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448636/commits/e97c02b9dc9855b20f715876d16e89201c17c933
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: was dropped on unstable
---
 pkgs/by-name/hi/hiawatha/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/hi/hiawatha/package.nix b/pkgs/by-name/hi/hiawatha/package.nix
index ae6d50abf579..3b7cd62c582a 100644
--- a/pkgs/by-name/hi/hiawatha/package.nix
+++ b/pkgs/by-name/hi/hiawatha/package.nix
@@ -75,6 +75,11 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = platforms.unix; # "Hiawatha runs perfectly on Linux, BSD and MacOS X"
     mainProgram = "hiawatha";
     maintainers = [ ];
+    knownVulnerabilities = [
+      "CVE-2025-57783: request smuggling"
+      "CVE-2025-57784: local authentication bypass"
+      "CVE-2025-57785: double free, possible arbitrary code execution"
+    ];
   };
 
 })
