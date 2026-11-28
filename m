From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] palp: use https for homepage, changelog
Date: Sat, 28 Nov 2026 21:23:30 +0000
Message-ID: <594727.patch.8968e592341c@nixpkgs.nixlore.dev>
In-Reply-To: <594727@nixpkgs.nixlore.dev>
References: <594727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594727/commits/8968e592341cfee5a9e8e0a9f23cd1e27e5bfd69
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/palp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/palp/package.nix b/pkgs/by-name/pa/palp/package.nix
index 485e39b7aecd..c0ceb1ea5735 100644
--- a/pkgs/by-name/pa/palp/package.nix
+++ b/pkgs/by-name/pa/palp/package.nix
@@ -81,10 +81,10 @@ stdenv.mkDerivation (finalAttrs: {
       algorithms work in any dimension and our key routine for vertex and
       facet enumeration compares well with existing packages.
     '';
-    homepage = "http://hep.itp.tuwien.ac.at/~kreuzer/CY/CYpalp.html";
+    homepage = "https://hep.itp.tuwien.ac.at/~kreuzer/CY/CYpalp.html";
     # Not really a changelog, but a one-line summary of each update that should
     # be reviewed on update.
-    changelog = "http://hep.itp.tuwien.ac.at/~kreuzer/CY/CYpalp.html";
+    changelog = "https://hep.itp.tuwien.ac.at/~kreuzer/CY/CYpalp.html";
     # Just a link on the website pointing to gpl -- now gplv3. When the last
     # version was released that pointed to gplv2 however, so thats probably
     # the right license.
