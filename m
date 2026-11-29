From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/tests/vengi-tools: add iedame to maintainers
Date: Sun, 29 Nov 2026 14:46:30 +0000
Message-ID: <595065.patch.f714980323f0@nixpkgs.nixlore.dev>
In-Reply-To: <595065@nixpkgs.nixlore.dev>
References: <595065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595065/commits/f714980323f030a733717fd82b4080b0d0abb2bc
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 nixos/tests/vengi-tools.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/vengi-tools.nix b/nixos/tests/vengi-tools.nix
index 2179449053b9..478c9e6831e4 100644
--- a/nixos/tests/vengi-tools.nix
+++ b/nixos/tests/vengi-tools.nix
@@ -2,7 +2,10 @@
 {
   name = "vengi-tools";
   meta = with pkgs.lib.maintainers; {
-    maintainers = [ fgaz ];
+    maintainers = [
+      fgaz
+      iedame
+    ];
   };
 
   nodes.machine =
