From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib.licenses: add sl
Date: Sat, 11 Jul 2026 11:55:44 +0000
Message-ID: <540727.patch.f358e9d06235@nixpkgs.nixlore.dev>
In-Reply-To: <540727@nixpkgs.nixlore.dev>
References: <540727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540727/commits/f358e9d062352e254c1f6f5ea1e5ac60228e52b1
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses/licenses.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/licenses/licenses.nix b/lib/licenses/licenses.nix
index 74180367b95a..dab8f8d9fdf6 100644
--- a/lib/licenses/licenses.nix
+++ b/lib/licenses/licenses.nix
@@ -1368,6 +1368,11 @@ lib.mapAttrs mkLicense (
       fullName = "Sun Industry Standards Source License 1.1";
     };
 
+    sl = {
+      spdxId = "SL";
+      fullName = "SL License";
+    };
+
     sleepycat = {
       spdxId = "Sleepycat";
       fullName = "Sleepycat License";
