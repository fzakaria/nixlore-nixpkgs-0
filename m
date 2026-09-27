From: "Sebastian Heiden" <sehHeiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] softmaker-{office,nx}: 2024.1234 -> 2026.1504
Date: Sun, 27 Sep 2026 20:17:56 +0000
Message-ID: <567623.patch.342c61427710@nixpkgs.nixlore.dev>
In-Reply-To: <567623@nixpkgs.nixlore.dev>
References: <567623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567623/commits/342c61427710e8e1a4a5e97d30eeb87f41b5cd54
X-GitHub-Login: sehHeiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/softmaker/softmaker-office-nx.nix | 4 ++--
 pkgs/applications/office/softmaker/softmaker-office.nix    | 6 +++---
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/office/softmaker/softmaker-office-nx.nix b/pkgs/applications/office/softmaker/softmaker-office-nx.nix
index 2cf897f78b5c..bb9373b4e375 100644
--- a/pkgs/applications/office/softmaker/softmaker-office-nx.nix
+++ b/pkgs/applications/office/softmaker/softmaker-office-nx.nix
@@ -6,9 +6,9 @@
   # overridable. This is useful when the upstream archive was replaced
   # and nixpkgs is not in sync yet.
   officeVersion ? {
-    version = "1234";
+    version = "1504";
     edition = "";
-    hash = "sha256-00bscKt+4aE94x6wKGqXh6tE2GiDll6F4gWZZBEl2JE=";
+    hash = "sha256-C2pVHiVSPuuuLffomNlezi91mILzQ22Qxz+mUD6JWbE=";
   },
 
   ...
diff --git a/pkgs/applications/office/softmaker/softmaker-office.nix b/pkgs/applications/office/softmaker/softmaker-office.nix
index db73e9d94c69..39ea2701367d 100644
--- a/pkgs/applications/office/softmaker/softmaker-office.nix
+++ b/pkgs/applications/office/softmaker/softmaker-office.nix
@@ -7,9 +7,9 @@
   # Softmaker Office or when the upstream archive was replaced and
   # nixpkgs is not in sync yet.
   officeVersion ? {
-    version = "1234";
-    edition = "2024";
-    hash = "sha256-oIO/p52ASIU0qjQqxp/l9GVrUK+LQNQxX1wKheKHT3w=";
+    version = "1504";
+    edition = "2026";
+    hash = "sha256-vf3r/MNzDRF7bPIDUK0Uqly27aLZwppp9favznC2EO8=";
   },
 
   ...
