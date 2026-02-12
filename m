From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.aioquic: add changelog to meta
Date: Thu, 12 Feb 2026 02:06:11 +0000
Message-ID: <489617.patch.7edb874d2a38@nixpkgs.nixlore.dev>
In-Reply-To: <489617@nixpkgs.nixlore.dev>
References: <489617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489617/commits/7edb874d2a38dd77d92e26d2fbb3426de602792f
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioquic/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/aioquic/default.nix b/pkgs/development/python-modules/aioquic/default.nix
index 68fe67073552..703cd81b3583 100644
--- a/pkgs/development/python-modules/aioquic/default.nix
+++ b/pkgs/development/python-modules/aioquic/default.nix
@@ -43,6 +43,7 @@ buildPythonPackage rec {
   meta = {
     description = "Implementation of QUIC and HTTP/3";
     homepage = "https://github.com/aiortc/aioquic";
+    changelog = "https://github.com/aiortc/aioquic/blob/${version}/docs/changelog.rst";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ onny ];
   };
