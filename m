From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.trectools: enable __structuredAttrs
Date: Sun, 30 Aug 2026 12:39:24 +0000
Message-ID: <558006.patch.d631d0f188c9@nixpkgs.nixlore.dev>
In-Reply-To: <558006@nixpkgs.nixlore.dev>
References: <558006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558006/commits/d631d0f188c92929bfec6eab5ff59a115867c610
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/trectools/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/trectools/default.nix b/pkgs/development/python-modules/trectools/default.nix
index bd4c87e3d4fe..f7e874b777f9 100644
--- a/pkgs/development/python-modules/trectools/default.nix
+++ b/pkgs/development/python-modules/trectools/default.nix
@@ -20,6 +20,8 @@ buildPythonPackage {
   version = "0.0.50";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "joaopalotti";
     repo = "trectools";
