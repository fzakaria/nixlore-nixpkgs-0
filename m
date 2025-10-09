From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] podman-tui: remove aaronjheng from maintainers
Date: Thu, 09 Oct 2025 14:13:57 +0000
Message-ID: <450304.patch.bc931a9167cb@nixpkgs.nixlore.dev>
In-Reply-To: <450304@nixpkgs.nixlore.dev>
References: <450304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450304/commits/bc931a9167cb7640996b37ef9583b910d7ebe736
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/podman-tui/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/po/podman-tui/package.nix b/pkgs/by-name/po/podman-tui/package.nix
index fa9dc7be25bc..f793403ea8ba 100644
--- a/pkgs/by-name/po/podman-tui/package.nix
+++ b/pkgs/by-name/po/podman-tui/package.nix
@@ -55,10 +55,7 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/containers/podman-tui";
     description = "Podman Terminal UI";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [
-      aaronjheng
-      iedame
-    ];
+    maintainers = with lib.maintainers; [ iedame ];
     mainProgram = "podman-tui";
   };
 })
