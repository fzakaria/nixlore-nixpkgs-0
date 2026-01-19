From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/47] maubot: remove superfluous pythonOlder
Date: Mon, 19 Jan 2026 15:53:50 +0000
Message-ID: <481668.patch.fb5be60e1e87@nixpkgs.nixlore.dev>
In-Reply-To: <481668@nixpkgs.nixlore.dev>
References: <481668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481668/commits/fb5be60e1e874e139df6256038d594f283d63a8a
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/maubot/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/networking/maubot/default.nix b/pkgs/tools/networking/maubot/default.nix
index 3288379b6025..a030049f5b3a 100644
--- a/pkgs/tools/networking/maubot/default.nix
+++ b/pkgs/tools/networking/maubot/default.nix
@@ -44,7 +44,6 @@ let
     pname = "maubot";
     version = "0.5.1";
     format = "setuptools";
-    disabled = python.pythonOlder "3.10";
 
     src = fetchPypi {
       inherit pname version;
