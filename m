From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.surt: enable __structuredAttrs
Date: Sun, 30 Aug 2026 10:44:47 +0000
Message-ID: <557975.patch.9806430f00f0@nixpkgs.nixlore.dev>
In-Reply-To: <557975@nixpkgs.nixlore.dev>
References: <557975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557975/commits/9806430f00f0c608244e48afac216d3726c4041c
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/surt/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/surt/default.nix b/pkgs/development/python-modules/surt/default.nix
index 036e5be9498c..30c4455f7f12 100644
--- a/pkgs/development/python-modules/surt/default.nix
+++ b/pkgs/development/python-modules/surt/default.nix
@@ -13,6 +13,8 @@ buildPythonPackage {
   version = "0.3.1";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "internetarchive";
     repo = "surt";
