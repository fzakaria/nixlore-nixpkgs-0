From: "Ron Yutkin" <ron@yutk.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add TwoUnderscorez
Date: Fri, 23 Jan 2026 17:15:22 +0000
Message-ID: <483119.patch.dff6df4a8e03@nixpkgs.nixlore.dev>
In-Reply-To: <483119@nixpkgs.nixlore.dev>
References: <483119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483119/commits/dff6df4a8e034fe89d9d2dd3f65cf633c3522189
X-GitHub-Login: TwoUnderscorez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix        | 9 +++++++++
 pkgs/by-name/mf/mfcj4540dw/package.nix | 2 +-
 2 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 2820d193b596..78bba83a427b 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -29858,6 +29858,15 @@
     githubId = 48321566;
     name = "Mira Chacku Purakal";
   };
+  TwoUnderscorez = {
+    name = "Ron Yutkin";
+    github = "TwoUnderscorez";
+    githubId = 25303006;
+    email = "ron@yutk.in";
+    keys = [
+      { fingerprint = "3014 C3E7 2ED8 427C 6F75  CF51 839A D2F5 88D8 728D"; }
+    ];
+  };
   twz123 = {
     name = "Tom Wieczorek";
     email = "tom@bibbu.net";
diff --git a/pkgs/by-name/mf/mfcj4540dw/package.nix b/pkgs/by-name/mf/mfcj4540dw/package.nix
index cfc816d7748b..6107fb5eea7b 100644
--- a/pkgs/by-name/mf/mfcj4540dw/package.nix
+++ b/pkgs/by-name/mf/mfcj4540dw/package.nix
@@ -155,7 +155,7 @@ stdenv.mkDerivation {
     homepage = "http://www.brother.com/";
     sourceProvenance = [ sourceTypes.binaryNativeCode ];
     license = licenses.unfree;
-    maintainers = [ ];
+    maintainers = [ maintainers.TwoUnderscorez ];
     platforms = [
       "i686-linux"
       "x86_64-linux"
