From: "Konrad Fronsdal" <konrad@fronsdal.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/dwl: add DesktopNames
Date: Sat, 28 Nov 2026 14:02:56 +0000
Message-ID: <594579.patch.e24d2734e37b@nixpkgs.nixlore.dev>
In-Reply-To: <594579@nixpkgs.nixlore.dev>
References: <594579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594579/commits/e24d2734e37b5acf1d27c6932c0699fa7c8161bf
X-GitHub-Login: KonradFronsdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/wayland/dwl.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/programs/wayland/dwl.nix b/nixos/modules/programs/wayland/dwl.nix
index 792166066672..85d32b6aa3d0 100644
--- a/nixos/modules/programs/wayland/dwl.nix
+++ b/nixos/modules/programs/wayland/dwl.nix
@@ -81,6 +81,7 @@ in
             Comment=Dynamic window manager for Wayland
             Exec=/etc/xdg/dwl-session
             Type=Application
+            DesktopNames=dwl
           '';
         };
 
