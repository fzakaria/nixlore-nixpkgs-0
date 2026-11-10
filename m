From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/15] python3Packages.uwsgi-chunked: remove defelo from maintainers
Date: Tue, 10 Nov 2026 16:46:23 +0000
Message-ID: <586244.patch.2e7c01199a60@nixpkgs.nixlore.dev>
In-Reply-To: <586244@nixpkgs.nixlore.dev>
References: <586244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586244/commits/2e7c01199a60aa88d63b7a5b64f5d9d89f732d24
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/uwsgi-chunked/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/uwsgi-chunked/default.nix b/pkgs/development/python-modules/uwsgi-chunked/default.nix
index 5d419fce1c12..4616b1abee02 100644
--- a/pkgs/development/python-modules/uwsgi-chunked/default.nix
+++ b/pkgs/development/python-modules/uwsgi-chunked/default.nix
@@ -33,6 +33,6 @@ buildPythonPackage rec {
     description = "WSGI application wrapper that handles Transfer-Encoding: chunked";
     homepage = "https://github.com/btimby/uwsgi-chunked";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ defelo ];
+    maintainers = [ ];
   };
 }
