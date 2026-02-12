From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] toxic: 0.16.1 -> 0.16.3
Date: Thu, 12 Feb 2026 18:54:31 +0000
Message-ID: <489882.patch.116d515cdd9f@nixpkgs.nixlore.dev>
In-Reply-To: <489882@nixpkgs.nixlore.dev>
References: <489882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489882/commits/116d515cdd9fdb9ce4767683db2a97805938abda
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/toxic/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/to/toxic/package.nix b/pkgs/by-name/to/toxic/package.nix
index feff10598d92..710a4cf06dc8 100644
--- a/pkgs/by-name/to/toxic/package.nix
+++ b/pkgs/by-name/to/toxic/package.nix
@@ -19,13 +19,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "toxic";
-  version = "0.16.1";
+  version = "0.16.3";
 
   src = fetchFromGitHub {
     owner = "TokTok";
     repo = "toxic";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HNZKQPNwKLvtT/0EJlDaJnGI04gpJqXHKjd/85H3zH8=";
+    hash = "sha256-0uKb31rIbKNsE2yGr0jliPnjuogfVnVTzwsIX90MVsM=";
   };
 
   makeFlags = [ "PREFIX=$(out)" ];
