From: "criyle" <git@goj.ac>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-judge: 1.9.10 -> 1.11.0
Date: Fri, 19 Dec 2025 21:06:56 +0000
Message-ID: <472513.patch.0c4f80ba4b57@nixpkgs.nixlore.dev>
In-Reply-To: <472513@nixpkgs.nixlore.dev>
References: <472513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472513/commits/0c4f80ba4b57dafe4f45d43334301481f0f945e4
X-GitHub-Login: criyle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-judge/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/go-judge/package.nix b/pkgs/by-name/go/go-judge/package.nix
index 0c8e0c8e359a..73712f98f719 100644
--- a/pkgs/by-name/go/go-judge/package.nix
+++ b/pkgs/by-name/go/go-judge/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "go-judge";
-  version = "1.9.10";
+  version = "1.11.0";
 
   src = fetchFromGitHub {
     owner = "criyle";
     repo = "go-judge";
     rev = "v${version}";
-    hash = "sha256-do+CvDEyYt9Yxrpkvyk6TWYt3TMjIcxkBQ8qf4rzT/E=";
+    hash = "sha256-9D//GOcnME4VW4cYKhJnMNdZOoeXrzz7uEOn8ZfujPY=";
   };
 
-  vendorHash = "sha256-XigQHewE0ehdMuYEktPSHcAZ3G1QxjoHVG616FZ9KZw=";
+  vendorHash = "sha256-pz/S2YIlPeGEkx+epQlDnFAUQdKET7r5c//Cu70V0Bo=";
 
   tags = [
     "nomsgpack"
