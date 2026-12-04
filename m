From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] lib.systems.inspect: add `isEC` to distinguish ARM64EC from ARM64
Date: Fri, 04 Dec 2026 15:37:10 +0000
Message-ID: <597544.patch.c85f47df0de8@nixpkgs.nixlore.dev>
In-Reply-To: <597544@nixpkgs.nixlore.dev>
References: <597544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597544/commits/c85f47df0de85409b9c06e966073c8676604709c
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/inspect.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
index 9455828b2f9f..d5307dc7fa8d 100644
--- a/lib/systems/inspect.nix
+++ b/lib/systems/inspect.nix
@@ -146,6 +146,11 @@ rec {
         bits = 64;
       };
     };
+    isEC = {
+      cpu = {
+        name = "arm64ec";
+      };
+    };
     isAarch = {
       cpu = {
         family = "arm";
