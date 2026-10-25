From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bulwark-plugins.gravatar: 1.3.1 -> 1.4.0
Date: Sun, 25 Oct 2026 09:48:02 +0000
Message-ID: <578720.patch.7de42aeb31ba@nixpkgs.nixlore.dev>
In-Reply-To: <578720@nixpkgs.nixlore.dev>
References: <578720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578720/commits/7de42aeb31babd8de2e80f0a95bf6353aee04af6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bulwark/plugins.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bu/bulwark/plugins.nix b/pkgs/by-name/bu/bulwark/plugins.nix
index a3c55ac1ded8..1b5066f4d821 100644
--- a/pkgs/by-name/bu/bulwark/plugins.nix
+++ b/pkgs/by-name/bu/bulwark/plugins.nix
@@ -112,10 +112,10 @@ in
   });
   gravatar = mkBulwarkPlugin (finalAttrs: {
     pname = "bulwark-plugin-gravatar";
-    version = "1.3.1";
+    version = "1.4.0";
     src = fetchzip {
       url = "https://extensions.bulwarkmail.org/api/v1/bundle/gravatar/${finalAttrs.version}";
-      hash = "sha256-Rz+xgBw4mfQcdGvQnPLrrW5i4nDQYwMt5Y37gZ2WxyE=";
+      hash = "sha256-7ddS1P364rYdDaxn8yivedlolmz0ZBSImL29wDCcmXA=";
       extension = "zip";
       stripRoot = false;
     };
