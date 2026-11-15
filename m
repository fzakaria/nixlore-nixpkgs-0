From: "Ravi Arnan" <raviarnankeren@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] psitop: restrict platforms to linux
Date: Sun, 15 Nov 2026 11:54:46 +0000
Message-ID: <588565.patch.cec303b3adf8@nixpkgs.nixlore.dev>
In-Reply-To: <588565@nixpkgs.nixlore.dev>
References: <588565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588565/commits/cec303b3adf8fd141bf50ce5a9f7facc323d2d8d
X-GitHub-Login: ravi-arnan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ps/psitop/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ps/psitop/package.nix b/pkgs/by-name/ps/psitop/package.nix
index 0370520693ab..17814239250e 100644
--- a/pkgs/by-name/ps/psitop/package.nix
+++ b/pkgs/by-name/ps/psitop/package.nix
@@ -28,5 +28,6 @@ buildGoModule (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ ravi-arnan ];
     mainProgram = "psitop";
+    platforms = lib.platforms.linux;
   };
 })
