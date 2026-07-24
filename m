From: "Muhammad Talal Anwar" <noreply@talal.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] kawkab-mono-font: add talal to maintainers
Date: Fri, 24 Jul 2026 19:14:47 +0000
Message-ID: <545352.patch.9fb8aa39dab4@nixpkgs.nixlore.dev>
In-Reply-To: <545352@nixpkgs.nixlore.dev>
References: <545352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545352/commits/9fb8aa39dab41dd957cd3c71a072241da2c19b59
X-GitHub-Login: talal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kawkab-mono-font/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ka/kawkab-mono-font/package.nix b/pkgs/by-name/ka/kawkab-mono-font/package.nix
index 5b7893094bda..1a162a1a5adc 100644
--- a/pkgs/by-name/ka/kawkab-mono-font/package.nix
+++ b/pkgs/by-name/ka/kawkab-mono-font/package.nix
@@ -28,5 +28,6 @@ stdenvNoCC.mkDerivation {
     downloadPage = "https://github.com/aiaf/kawkab-mono";
     changelog = "https://github.com/aiaf/kawkab-mono/releases/tag/v${version}";
     license = lib.licenses.ofl;
+    maintainers = with lib.maintainers; [ talal ];
   };
 }
