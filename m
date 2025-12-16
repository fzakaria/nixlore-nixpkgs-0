From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/50] python3Packages.specfile: fix hash mismatch error
Date: Tue, 16 Dec 2025 02:20:23 +0000
Message-ID: <471221.patch.14e79e01e189@nixpkgs.nixlore.dev>
In-Reply-To: <471221@nixpkgs.nixlore.dev>
References: <471221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471221/commits/14e79e01e189bb70bfa54e238687f3c95002ea00
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/specfile/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/specfile/default.nix b/pkgs/development/python-modules/specfile/default.nix
index ce46f03eea0f..ac6f24396969 100644
--- a/pkgs/development/python-modules/specfile/default.nix
+++ b/pkgs/development/python-modules/specfile/default.nix
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "packit";
     repo = "specfile";
     tag = version;
-    hash = "sha256-phzvQs49AC9SbmcQHWprfjHssF0ughDJ9KKVnUEB/gg=";
+    hash = "sha256-8/k9cMmOA7eMxW5dhUoDKcgD7KNo0AKrt4y5lBa167A=";
   };
 
   build-system = [
