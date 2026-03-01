From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] travis: mark vulnerable
Date: Sun, 01 Mar 2026 00:50:36 +0000
Message-ID: <495370.patch.39fe0a3a4fbf@nixpkgs.nixlore.dev>
In-Reply-To: <495370@nixpkgs.nixlore.dev>
References: <495370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495370/commits/39fe0a3a4fbf5059add7454da030570f1debd4cf
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: package dropped on unstable
---
 pkgs/by-name/tr/travis/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/tr/travis/package.nix b/pkgs/by-name/tr/travis/package.nix
index 06d571221be6..f5077e863f8b 100644
--- a/pkgs/by-name/tr/travis/package.nix
+++ b/pkgs/by-name/tr/travis/package.nix
@@ -21,5 +21,14 @@ bundlerEnv {
       zimbatm
       nicknovitski
     ];
+    knownVulnerabilities = [
+      "This package has not recieved updates upstream (from Travis CI) in 2+ years."
+      "Its outdated dependencies are known to have the following security issues:"
+      "CVE-2022-31163"
+      "CVE-2021-32740"
+      "CVE-2023-38037"
+      "CVE-2023-28120"
+      "CVE-2023-22796"
+    ];
   };
 }
