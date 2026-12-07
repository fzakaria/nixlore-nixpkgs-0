From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafana-loki: 3.7.10 -> 3.7.11
Date: Mon, 07 Dec 2026 14:04:33 +0000
Message-ID: <598774.patch.88435ccbfc21@nixpkgs.nixlore.dev>
In-Reply-To: <598774@nixpkgs.nixlore.dev>
References: <598774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598774/commits/88435ccbfc21238627b45ffa1fc76e9269cd0c22
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grafana-loki/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/grafana-loki/package.nix b/pkgs/by-name/gr/grafana-loki/package.nix
index ebf200edf737..517ae46221c3 100644
--- a/pkgs/by-name/gr/grafana-loki/package.nix
+++ b/pkgs/by-name/gr/grafana-loki/package.nix
@@ -9,14 +9,14 @@
 }:
 
 buildGoModule (finalAttrs: {
-  version = "3.7.10";
+  version = "3.7.11";
   pname = "grafana-loki";
 
   src = fetchFromGitHub {
     owner = "grafana";
     repo = "loki";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-hEzhXFejqJbDdQ5OyV2U2wqQyAm8IovbCoSMzumTeio=";
+    hash = "sha256-YLWds0cLvsjnz45+dCV5Jo/zIdM4AjDSsrU6drRl0EE=";
   };
 
   vendorHash = null;
