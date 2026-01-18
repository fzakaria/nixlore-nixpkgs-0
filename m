From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/43] open-web-calendar: remove superfluous pythonOlder
Date: Sun, 18 Jan 2026 14:27:48 +0000
Message-ID: <481332.patch.17566eb41426@nixpkgs.nixlore.dev>
In-Reply-To: <481332@nixpkgs.nixlore.dev>
References: <481332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481332/commits/17566eb414269c95542057fdfb278687ac672a0c
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/open-web-calendar/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/op/open-web-calendar/package.nix b/pkgs/by-name/op/open-web-calendar/package.nix
index b3b12768becf..f5295707e3c5 100644
--- a/pkgs/by-name/op/open-web-calendar/package.nix
+++ b/pkgs/by-name/op/open-web-calendar/package.nix
@@ -15,8 +15,6 @@ python.pkgs.buildPythonApplication rec {
   version = "1.49";
   pyproject = true;
 
-  disabled = python.pythonOlder "3.9";
-
   src = fetchPypi {
     inherit version;
     pname = "open_web_calendar";
