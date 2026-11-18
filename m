From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bulwark-plugins.gravatar: 1.3.1 -> 1.4.1
Date: Wed, 18 Nov 2026 07:19:01 +0000
Message-ID: <589784.patch.90116e4509c3@nixpkgs.nixlore.dev>
In-Reply-To: <589784@nixpkgs.nixlore.dev>
References: <589784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589784/commits/90116e4509c3bffac48bf6a4bcc5a818d5274c0b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bulwark/plugins.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bu/bulwark/plugins.nix b/pkgs/by-name/bu/bulwark/plugins.nix
index a3c55ac1ded8..cd59f9cf34e0 100644
--- a/pkgs/by-name/bu/bulwark/plugins.nix
+++ b/pkgs/by-name/bu/bulwark/plugins.nix
@@ -112,10 +112,10 @@ in
   });
   gravatar = mkBulwarkPlugin (finalAttrs: {
     pname = "bulwark-plugin-gravatar";
-    version = "1.3.1";
+    version = "1.4.1";
     src = fetchzip {
       url = "https://extensions.bulwarkmail.org/api/v1/bundle/gravatar/${finalAttrs.version}";
-      hash = "sha256-Rz+xgBw4mfQcdGvQnPLrrW5i4nDQYwMt5Y37gZ2WxyE=";
+      hash = "sha256-6OO51npBcvOQz+w420d8dfKh3BriuQy2lJIXKjCZYfM=";
       extension = "zip";
       stripRoot = false;
     };
