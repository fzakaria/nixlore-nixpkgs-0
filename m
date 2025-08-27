From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fittrackee: relax deps for fitdecode
Date: Wed, 27 Aug 2025 20:29:22 +0000
Message-ID: <437658.patch.f7bf875d55bd@nixpkgs.nixlore.dev>
In-Reply-To: <437658@nixpkgs.nixlore.dev>
References: <437658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437658/commits/f7bf875d55bd0e12b7e46aeea439b9176e213f7b
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fittrackee/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fi/fittrackee/package.nix b/pkgs/by-name/fi/fittrackee/package.nix
index d98509391e6c..f285a78a6a35 100644
--- a/pkgs/by-name/fi/fittrackee/package.nix
+++ b/pkgs/by-name/fi/fittrackee/package.nix
@@ -24,6 +24,7 @@ python3Packages.buildPythonApplication rec {
 
   pythonRelaxDeps = [
     "authlib"
+    "fitdecode"
     "flask"
     "flask-limiter"
     "flask-migrate"
