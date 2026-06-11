From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.syslog-rfc5424-formatter: enable __structuredAttrs
Date: Thu, 11 Jun 2026 14:24:34 +0000
Message-ID: <530747.patch.99b6bf5ee9c5@nixpkgs.nixlore.dev>
In-Reply-To: <530747@nixpkgs.nixlore.dev>
References: <530747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530747/commits/99b6bf5ee9c557a35ae39d37bc43d40374200409
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/syslog-rfc5424-formatter/default.nix         | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/syslog-rfc5424-formatter/default.nix b/pkgs/development/python-modules/syslog-rfc5424-formatter/default.nix
index c3fc676da5c9..b4dd7387af09 100644
--- a/pkgs/development/python-modules/syslog-rfc5424-formatter/default.nix
+++ b/pkgs/development/python-modules/syslog-rfc5424-formatter/default.nix
@@ -9,6 +9,8 @@ buildPythonPackage (finalAttrs: {
   version = "1.2.3";
   format = "setuptools";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "easypost";
     repo = "syslog-rfc5424-formatter";
