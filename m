From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 65/65] mautrix-telegram: remove superfluous pythonOlder
Date: Sat, 17 Jan 2026 15:56:08 +0000
Message-ID: <481065.patch.0a28c33c7aee@nixpkgs.nixlore.dev>
In-Reply-To: <481065@nixpkgs.nixlore.dev>
References: <481065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481065/commits/0a28c33c7aeee70d703ff59282e4fab5cc95507e
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mautrix-telegram/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/servers/mautrix-telegram/default.nix b/pkgs/servers/mautrix-telegram/default.nix
index ce006b56011c..3d641de72490 100644
--- a/pkgs/servers/mautrix-telegram/default.nix
+++ b/pkgs/servers/mautrix-telegram/default.nix
@@ -26,7 +26,6 @@ in
 python.pkgs.buildPythonPackage rec {
   pname = "mautrix-telegram";
   version = "0.15.3";
-  disabled = python.pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "mautrix";
