From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.trampoline: modernize
Date: Fri, 31 Jul 2026 15:26:32 +0000
Message-ID: <547798.patch.1e5da5635bb2@nixpkgs.nixlore.dev>
In-Reply-To: <547798@nixpkgs.nixlore.dev>
References: <547798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547798/commits/1e5da5635bb2cf9c32a2828f02416370d1957afd
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/trampoline/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/trampoline/default.nix b/pkgs/development/python-modules/trampoline/default.nix
index 08a3ebb68d0d..ef8997a8c409 100644
--- a/pkgs/development/python-modules/trampoline/default.nix
+++ b/pkgs/development/python-modules/trampoline/default.nix
@@ -11,6 +11,8 @@ buildPythonPackage {
   version = "0.1.2";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   # only wheel on pypi, no tags on git
   src = fetchFromGitLab {
     owner = "ferreum";
