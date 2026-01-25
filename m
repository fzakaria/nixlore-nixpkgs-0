From: =?utf-8?q?Martin_Ha=CC=88cker?= <spamfaenger@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hns: add maintainer dwt
Date: Sun, 25 Jan 2026 13:09:10 +0000
Message-ID: <483631.patch.359f7eed9f38@nixpkgs.nixlore.dev>
In-Reply-To: <483631@nixpkgs.nixlore.dev>
References: <483631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483631/commits/359f7eed9f38a362b07b294e3917f5cb315fdab8
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hn/hns/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/hn/hns/package.nix b/pkgs/by-name/hn/hns/package.nix
index dd4072eb9e05..a017974fb113 100644
--- a/pkgs/by-name/hn/hns/package.nix
+++ b/pkgs/by-name/hn/hns/package.nix
@@ -38,6 +38,9 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     description = "Speech-to-text CLI to transcribe voice from microphone directly to clipboard";
     homepage = "https://hns-cli.dev";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ afh ];
+    maintainers = with lib.maintainers; [
+      afh
+      dwt
+    ];
   };
 })
