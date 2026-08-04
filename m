From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] charles: 5.1 -> 5.2.1
Date: Tue, 04 Aug 2026 02:16:52 +0000
Message-ID: <549007.patch.f29d6965f6f4@nixpkgs.nixlore.dev>
In-Reply-To: <549007@nixpkgs.nixlore.dev>
References: <549007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549007/commits/f29d6965f6f4b138fdadf814c58c25ae3d73ef2b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/charles/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/charles/default.nix b/pkgs/applications/networking/charles/default.nix
index f9f70bee1b5a..944787fef4e6 100644
--- a/pkgs/applications/networking/charles/default.nix
+++ b/pkgs/applications/networking/charles/default.nix
@@ -114,8 +114,8 @@ in
 {
   charles5 = (
     generic {
-      version = "5.1";
-      hash = "sha256-gExmuh1A21QGkfcmcwPPgk51Ag7Ced9kPTHha2ofbKg=";
+      version = "5.2.1";
+      hash = "sha256-li08tpPDumfXnjeVkkNdO7kRhxqyrGIaWCWU2rV1fu8=";
       platform = "_x86_64";
       jdk = jdk25;
 
