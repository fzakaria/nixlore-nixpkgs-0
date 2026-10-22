From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xss-lock: modernize
Date: Thu, 22 Oct 2026 20:01:05 +0000
Message-ID: <577517.patch.98d94ebc1e35@nixpkgs.nixlore.dev>
In-Reply-To: <577517@nixpkgs.nixlore.dev>
References: <577517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577517/commits/98d94ebc1e3523028c4099819e044b90a8140cb8
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xs/xss-lock/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xs/xss-lock/package.nix b/pkgs/by-name/xs/xss-lock/package.nix
index 1aa5f26c278d..0bd65d319027 100644
--- a/pkgs/by-name/xs/xss-lock/package.nix
+++ b/pkgs/by-name/xs/xss-lock/package.nix
@@ -17,11 +17,14 @@ stdenv.mkDerivation {
   pname = "xss-lock";
   version = "0.3.0-unstable-2018-05-31";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "xdbob";
     repo = "xss-lock";
     rev = "cd0b89df9bac1880ea6ea830251c6b4492d505a5";
-    sha256 = "040nqgfh564frvqkrkmak3x3h0yadz6kzk81jkfvd9vd20a9drh7";
+    hash = "sha256-B+aWFBBtp7bdlAHNP81vygM4+piqzjzxzo6YAt3DFhA=";
   };
 
   patches = [
