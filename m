From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bulwark-plugins.calendar-agenda: 1.2.1 -> 1.4.5
Date: Sun, 29 Nov 2026 17:02:29 +0000
Message-ID: <595126.patch.7f66c9c32234@nixpkgs.nixlore.dev>
In-Reply-To: <595126@nixpkgs.nixlore.dev>
References: <595126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595126/commits/7f66c9c3223417f1ee15c49ffd98028c749ffd1d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bulwark/plugins.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bu/bulwark/plugins.nix b/pkgs/by-name/bu/bulwark/plugins.nix
index a3c55ac1ded8..472a8067fc3d 100644
--- a/pkgs/by-name/bu/bulwark/plugins.nix
+++ b/pkgs/by-name/bu/bulwark/plugins.nix
@@ -64,10 +64,10 @@ in
 
   calendar-agenda = mkBulwarkPlugin (finalAttrs: {
     pname = "bulwark-plugin-calendar-agenda";
-    version = "1.2.1";
+    version = "1.4.5";
     src = fetchzip {
       url = "https://extensions.bulwarkmail.org/api/v1/bundle/calendar-agenda/${finalAttrs.version}";
-      hash = "sha256-p6RIndNGifU70JadAbWmTT5RE2kOgEVmXKCaa6CkFp0=";
+      hash = "sha256-noCpoXPEfwNbX6dkSFIrlGbF75CbDeRwo727sRu+87k=";
       extension = "zip";
       stripRoot = false;
     };
