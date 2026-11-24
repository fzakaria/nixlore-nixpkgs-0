From: "Skye J" <skye@skyenet.online>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kpcli: update perl dependencies
Date: Tue, 24 Nov 2026 16:12:40 +0000
Message-ID: <592635.patch.c85dd332e7b4@nixpkgs.nixlore.dev>
In-Reply-To: <592635@nixpkgs.nixlore.dev>
References: <592635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592635/commits/c85dd332e7b463c26a6a893b6a8752095a65c3e9
X-GitHub-Login: skyethepinkcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kp/kpcli/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/kp/kpcli/package.nix b/pkgs/by-name/kp/kpcli/package.nix
index c7c23b697267..02060ce1be42 100644
--- a/pkgs/by-name/kp/kpcli/package.nix
+++ b/pkgs/by-name/kp/kpcli/package.nix
@@ -53,6 +53,12 @@ stdenv.mkDerivation (finalAttrs: {
             XMLParser
             boolean
             namespaceclean
+            CryptArgon2
+            IteratorSimple
+            ScopeGuard
+            XMLLibXML
+            XMLParser
+            XMLSAXBase
           ]
           ++ lib.optional stdenv.hostPlatform.isDarwin MacPasteboard
         )
