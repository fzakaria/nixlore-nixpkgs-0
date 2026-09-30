From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vunnel: enable darwin support
Date: Wed, 30 Sep 2026 10:47:18 +0000
Message-ID: <568576.patch.60f1dbabaa59@nixpkgs.nixlore.dev>
In-Reply-To: <568576@nixpkgs.nixlore.dev>
References: <568576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568576/commits/60f1dbabaa59705cf169ecf47843d1ff66347130
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vu/vunnel/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/vu/vunnel/package.nix b/pkgs/by-name/vu/vunnel/package.nix
index 81045d0a3bcc..06bcca512525 100644
--- a/pkgs/by-name/vu/vunnel/package.nix
+++ b/pkgs/by-name/vu/vunnel/package.nix
@@ -79,6 +79,8 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     "test_status"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Tool for collecting vulnerability data from various sources";
     homepage = "https://github.com/anchore/vunnel";
