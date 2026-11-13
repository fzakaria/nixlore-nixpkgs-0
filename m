From: "Xu Colin" <colinxu2020@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/34] dd-agent.datadog-agent: fix license
Date: Fri, 13 Nov 2026 11:32:25 +0000
Message-ID: <587622.patch.1899fe92b5cf@nixpkgs.nixlore.dev>
In-Reply-To: <587622@nixpkgs.nixlore.dev>
References: <587622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587622/commits/1899fe92b5cffe19e6318c14995131d7c40060d6
X-GitHub-Login: colinxu2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Xu Colin <colinxu2020@gmail.com>
---
 pkgs/tools/networking/dd-agent/datadog-agent.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/dd-agent/datadog-agent.nix b/pkgs/tools/networking/dd-agent/datadog-agent.nix
index 003aa2c5c0f4..5378ab5843ae 100644
--- a/pkgs/tools/networking/dd-agent/datadog-agent.nix
+++ b/pkgs/tools/networking/dd-agent/datadog-agent.nix
@@ -130,7 +130,10 @@ buildGoModule rec {
       -- v6 new golang implementation.
     '';
     homepage = "https://www.datadoghq.com";
-    license = lib.licenses.bsd3;
+    license = lib.licenses.AND [
+      lib.licenses.asl20
+      lib.licenses.gpl2Only
+    ];
     maintainers = with lib.maintainers; [
       thoughtpolice
     ];
