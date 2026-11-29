From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bulwark-plugins.external-mail-warning: 1.3.1 -> 1.6.2
Date: Sun, 29 Nov 2026 16:50:06 +0000
Message-ID: <595118.patch.a58cdd94e5c5@nixpkgs.nixlore.dev>
In-Reply-To: <595118@nixpkgs.nixlore.dev>
References: <595118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595118/commits/a58cdd94e5c5b25b9acb827b28c6e85fb7bee527
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bulwark/plugins.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bu/bulwark/plugins.nix b/pkgs/by-name/bu/bulwark/plugins.nix
index a3c55ac1ded8..20fe4f0c70af 100644
--- a/pkgs/by-name/bu/bulwark/plugins.nix
+++ b/pkgs/by-name/bu/bulwark/plugins.nix
@@ -96,10 +96,10 @@ in
   });
   external-mail-warning = mkBulwarkPlugin (finalAttrs: {
     pname = "bulwark-plugin-external-mail-warning";
-    version = "1.3.1";
+    version = "1.6.2";
     src = fetchzip {
       url = "https://extensions.bulwarkmail.org/api/v1/bundle/external-mail-warning/${finalAttrs.version}";
-      hash = "sha256-J0+WCqc8GGw8txZ1g/4JhnivcLA5iuZOQdlXuUSJMxA=";
+      hash = "sha256-xDpjCp/APtH9CSQY4Je1Uaaq4Nutaj8PfTJDkhjR0to=";
       extension = "zip";
       stripRoot = false;
     };
