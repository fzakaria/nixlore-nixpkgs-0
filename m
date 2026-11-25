From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ics-query: relax deps and fix build
Date: Wed, 25 Nov 2026 17:53:38 +0000
Message-ID: <593192.patch.b0622960170b@nixpkgs.nixlore.dev>
In-Reply-To: <593192@nixpkgs.nixlore.dev>
References: <593192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593192/commits/b0622960170bdc60904244ff001b3e84abeb8634
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/ic/ics-query/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ic/ics-query/package.nix b/pkgs/by-name/ic/ics-query/package.nix
index 7a5a6c47e428..b22bc87238cc 100644
--- a/pkgs/by-name/ic/ics-query/package.nix
+++ b/pkgs/by-name/ic/ics-query/package.nix
@@ -42,6 +42,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ];
 
   pythonRelaxDeps = [
+    "icalendar"
+    "click"
     "recurring-ical-events"
     "tzdata"
     "tzlocal"
