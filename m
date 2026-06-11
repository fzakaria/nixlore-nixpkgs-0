From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.syslog-rfc5424-formatter: add changelog
Date: Thu, 11 Jun 2026 14:24:36 +0000
Message-ID: <530747.patch.d7094b961e2d@nixpkgs.nixlore.dev>
In-Reply-To: <530747@nixpkgs.nixlore.dev>
References: <530747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530747/commits/d7094b961e2d411a3cb171d0fc5975d7e2453f11
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/syslog-rfc5424-formatter/default.nix          | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/syslog-rfc5424-formatter/default.nix b/pkgs/development/python-modules/syslog-rfc5424-formatter/default.nix
index aadb2d5e5ee4..761e079d76c4 100644
--- a/pkgs/development/python-modules/syslog-rfc5424-formatter/default.nix
+++ b/pkgs/development/python-modules/syslog-rfc5424-formatter/default.nix
@@ -31,6 +31,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Python logging formatter for emitting RFC5424 Syslog messages";
     homepage = "https://github.com/easypost/syslog-rfc5424-formatter";
+    changelog = "https://github.com/EasyPost/syslog-rfc5424-formatter/blob/v${finalAttrs.version}/CHANGES.md";
     license = with lib.licenses; [ isc ];
     maintainers = with lib.maintainers; [ fab ];
   };
