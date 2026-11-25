From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ics-query: relax deps and fix build
Date: Wed, 25 Nov 2026 19:46:02 +0000
Message-ID: <593250.patch.a3937c788883@nixpkgs.nixlore.dev>
In-Reply-To: <593250@nixpkgs.nixlore.dev>
References: <593250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593250/commits/a3937c78888337a0a8578f6d0fd97ad48c9d460f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
(cherry picked from commit b0622960170bdc60904244ff001b3e84abeb8634)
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
