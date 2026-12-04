From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] t3code: expose the runtime packages in passthru
Date: Fri, 04 Dec 2026 09:18:26 +0000
Message-ID: <597431.patch.0f989c3ca55a@nixpkgs.nixlore.dev>
In-Reply-To: <597431@nixpkgs.nixlore.dev>
References: <597431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597431/commits/0f989c3ca55a500ed54da4293e861f8566b1159f
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/t3/t3code/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
index 2391b3c2f315..1764478625f8 100644
--- a/pkgs/by-name/t3/t3code/package.nix
+++ b/pkgs/by-name/t3/t3code/package.nix
@@ -97,6 +97,7 @@ symlinkJoin {
   '';
 
   passthru = {
+    inherit runtimePackages;
     unwrapped = t3code-unwrapped;
     resourceMonitor = t3code-resource-monitor;
   }
