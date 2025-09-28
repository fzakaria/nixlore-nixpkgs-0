From: "Joshua Peek" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ython3Packages.llm-jq: add erethon and philiptaron as maintainers
Date: Sun, 28 Sep 2025 17:49:28 +0000
Message-ID: <446952.patch.93f95b86068e@nixpkgs.nixlore.dev>
In-Reply-To: <446952@nixpkgs.nixlore.dev>
References: <446952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446952/commits/93f95b86068ee86ce8c35deb455ea0d694ed4777
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/llm-jq/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/llm-jq/default.nix b/pkgs/development/python-modules/llm-jq/default.nix
index f88e6ae566f4..4769b5b6a99b 100644
--- a/pkgs/development/python-modules/llm-jq/default.nix
+++ b/pkgs/development/python-modules/llm-jq/default.nix
@@ -31,6 +31,10 @@ buildPythonPackage rec {
     homepage = "https://github.com/simonw/llm-jq";
     changelog = "https://github.com/simonw/llm-jq/releases/tag/${version}";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ josh ];
+    maintainers = with lib.maintainers; [
+      erethon
+      josh
+      philiptaron
+    ];
   };
 }
