From: "XlNTARO" <dmitrolutianskiy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freeoffice: 2024.1220 -> 2024.1234
Date: Fri, 03 Jul 2026 11:52:08 +0000
Message-ID: <538100.patch.b9e414106b70@nixpkgs.nixlore.dev>
In-Reply-To: <538100@nixpkgs.nixlore.dev>
References: <538100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538100/commits/b9e414106b701f7dc6275ff352530cf4dcf9dc35
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7cb7e835aa5e1ead2f5d4e5571941e0bdcc84e15)
---
 pkgs/applications/office/softmaker/freeoffice.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/office/softmaker/freeoffice.nix b/pkgs/applications/office/softmaker/freeoffice.nix
index 39cf3351dace..85a079b218f8 100644
--- a/pkgs/applications/office/softmaker/freeoffice.nix
+++ b/pkgs/applications/office/softmaker/freeoffice.nix
@@ -6,9 +6,9 @@
   # overridable. This is useful when the upstream archive was replaced
   # and nixpkgs is not in sync yet.
   officeVersion ? {
-    version = "1220";
+    version = "1234";
     edition = "2024";
-    hash = "sha256-F1Srm3/4UPifYls21MhjbpxSyLaT0gEVzEMQF0gIzi0=";
+    hash = "sha256-q5QUevkSxdh622ZMhwbO44HLJowpg0vwv9de7hdOUQQ=";
   },
 
   ...
