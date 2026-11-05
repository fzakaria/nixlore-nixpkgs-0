From: "Stefan Haan" <stefan@kikeriki.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qxmpp: 1.17.0 -> 1.17.1
Date: Thu, 05 Nov 2026 00:45:55 +0000
Message-ID: <583405.patch.6d3c4484a571@nixpkgs.nixlore.dev>
In-Reply-To: <583405@nixpkgs.nixlore.dev>
References: <583405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583405/commits/6d3c4484a57186131df7610eaa69f13a6fb9b53f
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qx/qxmpp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qx/qxmpp/package.nix b/pkgs/by-name/qx/qxmpp/package.nix
index 4ad29e8f7794..c92c2c7f6045 100644
--- a/pkgs/by-name/qx/qxmpp/package.nix
+++ b/pkgs/by-name/qx/qxmpp/package.nix
@@ -16,14 +16,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "qxmpp";
-  version = "1.17.0";
+  version = "1.17.1";
 
   src = fetchFromGitLab {
     domain = "invent.kde.org";
     owner = "libraries";
     repo = "qxmpp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ahuOGVofKI3u35BgplHBI7xXnZYGWFR0PQwxE5Gqi5Q=";
+    hash = "sha256-RHQhpSpjmf1gyuuLde9Su5GifVq2ooFQnrjOx611Xv8=";
   };
 
   nativeBuildInputs = [
