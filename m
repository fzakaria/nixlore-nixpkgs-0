From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] music-assistant: include pywiim for wiim provider
Date: Sat, 19 Sep 2026 15:37:51 +0000
Message-ID: <564967.patch.2f43fe08feee@nixpkgs.nixlore.dev>
In-Reply-To: <564967@nixpkgs.nixlore.dev>
References: <564967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564967/commits/2f43fe08feee140d22c8539b680752585a36f214
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/music-assistant/providers.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mu/music-assistant/providers.nix b/pkgs/by-name/mu/music-assistant/providers.nix
index 0e9f91067c7c..2af4a09dc4da 100644
--- a/pkgs/by-name/mu/music-assistant/providers.nix
+++ b/pkgs/by-name/mu/music-assistant/providers.nix
@@ -364,8 +364,9 @@
     ];
     wiim =
       ps: with ps; [
+        pywiim
         wiim
-      ]; # missing pywiim
+      ];
     wikipedia = ps: [
     ];
     yandex_music =
