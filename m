From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] vscodium-from-source: set __structuredAttrs
Date: Thu, 26 Nov 2026 19:56:17 +0000
Message-ID: <593801.patch.29a8e8befd50@nixpkgs.nixlore.dev>
In-Reply-To: <593801@nixpkgs.nixlore.dev>
References: <593801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593801/commits/29a8e8befd506b23c9028254fa5e4f43e78e3978
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126195617.QiKq0VqMxLPn9lAUcvZ4JYWweWbRK_xNiaoDjJWjOa0@z>

---
 pkgs/by-name/vs/vscodium-from-source/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/vs/vscodium-from-source/package.nix b/pkgs/by-name/vs/vscodium-from-source/package.nix
index d338e87280ac..ace32fbff91b 100644
--- a/pkgs/by-name/vs/vscodium-from-source/package.nix
+++ b/pkgs/by-name/vs/vscodium-from-source/package.nix
@@ -96,6 +96,9 @@ stdenv.mkDerivation (
     pname = "vscodium";
     version = "1.143.17232";
 
+    __structuredAttrs = true;
+    strictDeps = true;
+
     src = fetchFromGitHub {
       owner = "VSCodium";
       repo = "vscodium";
