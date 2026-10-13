From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] materialgram: mark knownVulnerabilities CVE-2026-107181
Date: Tue, 13 Oct 2026 22:23:59 +0000
Message-ID: <573800.patch.34c915da334c@nixpkgs.nixlore.dev>
In-Reply-To: <573800@nixpkgs.nixlore.dev>
References: <573800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573800/commits/34c915da334c277abc53a5ac8062f73ce7314d9d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ce3331cfc774e757952cf346122ac6af0fbeb964)
---
 pkgs/by-name/ma/materialgram/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ma/materialgram/package.nix b/pkgs/by-name/ma/materialgram/package.nix
index 36642598b45d..03ffde0a42ab 100644
--- a/pkgs/by-name/ma/materialgram/package.nix
+++ b/pkgs/by-name/ma/materialgram/package.nix
@@ -35,6 +35,9 @@ telegram-desktop.override {
           stellessia
         ];
         mainProgram = "materialgram";
+        knownVulnerabilities = [
+          "CVE-2026-107181: Telegram Desktop before 7.2.9 IPC Record Injection File Exfiltration via interpret: Scheme"
+        ];
       };
     }
   );
