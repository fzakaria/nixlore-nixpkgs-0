From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pzip: mark vulnerable
Date: Fri, 24 Jul 2026 21:04:43 +0000
Message-ID: <545387.patch.b0f6314e7771@nixpkgs.nixlore.dev>
In-Reply-To: <545387@nixpkgs.nixlore.dev>
References: <545387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545387/commits/b0f6314e77713b992b2bd05ee783d9ce1dcf8f6a
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 84d9ee391dc76b4729591452a5e962a92d5ac938)
---
 pkgs/by-name/pz/pzip/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/pz/pzip/package.nix b/pkgs/by-name/pz/pzip/package.nix
index 7d87526404a5..0b62d8e430df 100644
--- a/pkgs/by-name/pz/pzip/package.nix
+++ b/pkgs/by-name/pz/pzip/package.nix
@@ -34,5 +34,8 @@ buildGoModule (finalAttrs: {
     license = lib.licenses.asl20;
     maintainers = [ ];
     mainProgram = "pzip";
+    knownVulnerabilities = [
+      "Path traversal vulnerability, see https://github.com/ybirader/pzip/issues/15"
+    ];
   };
 })
