From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tiddit: set pname
Date: Mon, 02 Feb 2026 12:27:09 +0000
Message-ID: <486262.patch.d6c18ae5a86b@nixpkgs.nixlore.dev>
In-Reply-To: <486262@nixpkgs.nixlore.dev>
References: <486262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486262/commits/d6c18ae5a86b390fc8647d682f51d7120a9a2228
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tiddit/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ti/tiddit/package.nix b/pkgs/by-name/ti/tiddit/package.nix
index 97851f95bd49..43799ae71b08 100644
--- a/pkgs/by-name/ti/tiddit/package.nix
+++ b/pkgs/by-name/ti/tiddit/package.nix
@@ -7,7 +7,7 @@
   python3Packages,
 }:
 python3Packages.buildPythonApplication rec {
-  name = "tiddit";
+  pname = "tiddit";
   version = "3.6.1";
   pyproject = true;
 
