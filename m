From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] papra: add miniharinn as a maintainer
Date: Tue, 07 Apr 2026 19:24:28 +0000
Message-ID: <507696.patch.a5f1fae77b95@nixpkgs.nixlore.dev>
In-Reply-To: <507696@nixpkgs.nixlore.dev>
References: <507696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507696/commits/a5f1fae77b9560e1b49879ead359e59c7ab9f204
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/papra/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pa/papra/package.nix b/pkgs/by-name/pa/papra/package.nix
index 8db20eac2306..267178a7f302 100644
--- a/pkgs/by-name/pa/papra/package.nix
+++ b/pkgs/by-name/pa/papra/package.nix
@@ -97,6 +97,9 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://papra.app/";
     changelog = "https://github.com/papra-hq/papra/releases";
     license = lib.licenses.agpl3Only;
-    maintainers = with lib.maintainers; [ wariuccio ];
+    maintainers = with lib.maintainers; [
+      wariuccio
+      miniharinn
+    ];
   };
 })
