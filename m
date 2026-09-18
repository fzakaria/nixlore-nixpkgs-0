From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rspamd: 4.1.5 -> 4.2.0
Date: Fri, 18 Sep 2026 13:20:44 +0000
Message-ID: <564592.patch.f302d1b7e86c@nixpkgs.nixlore.dev>
In-Reply-To: <564592@nixpkgs.nixlore.dev>
References: <564592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564592/commits/f302d1b7e86cb277bdbff4a9866eac06d04433ec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rspamd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rs/rspamd/package.nix b/pkgs/by-name/rs/rspamd/package.nix
index 20429052de6b..835ad0311903 100644
--- a/pkgs/by-name/rs/rspamd/package.nix
+++ b/pkgs/by-name/rs/rspamd/package.nix
@@ -46,13 +46,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rspamd";
-  version = "4.1.5";
+  version = "4.2.0";
 
   src = fetchFromGitHub {
     owner = "rspamd";
     repo = "rspamd";
     tag = finalAttrs.version;
-    hash = "sha256-2Sazb+7dC+d/biypU8PSJJ1v3detQy07wvKaPxwT4Zk=";
+    hash = "sha256-vnNs+6e+rXrlHeNEqNOhl1yiDp0T1dokqZxL8Aw1OLE=";
   };
 
   nativeBuildInputs = [
