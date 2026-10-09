From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] materialgram: mark knownVulnerabilities CVE-2026-107181
Date: Fri, 09 Oct 2026 19:57:16 +0000
Message-ID: <572228.patch.ce3331cfc774@nixpkgs.nixlore.dev>
In-Reply-To: <572228@nixpkgs.nixlore.dev>
References: <572228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572228/commits/ce3331cfc774e757952cf346122ac6af0fbeb964
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
