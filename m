From: "Wael Nasreddine" <wael.nasreddine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/18] nixos/tests/ncps: Add kalbasit as a maintainer
Date: Tue, 30 Dec 2025 22:10:43 +0000
Message-ID: <475423.patch.4e089a6eab03@nixpkgs.nixlore.dev>
In-Reply-To: <475423@nixpkgs.nixlore.dev>
References: <475423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475423/commits/4e089a6eab0371db7e6b8eef1f8ad603e2b537e6
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/ncps.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/tests/ncps.nix b/nixos/tests/ncps.nix
index e46f7eb3d24b..6f9ade50aa24 100644
--- a/nixos/tests/ncps.nix
+++ b/nixos/tests/ncps.nix
@@ -6,6 +6,9 @@
 
 {
   name = "ncps";
+  meta = with lib.maintainers; {
+    maintainers = [ kalbasit ];
+  };
 
   nodes = {
     harmonia = {
