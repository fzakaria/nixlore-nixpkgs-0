From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ao3downloader: 2026.2.0 -> 2026.4.2, fix build
Date: Sat, 11 Apr 2026 09:35:54 +0000
Message-ID: <508916.patch.034c50c55052@nixpkgs.nixlore.dev>
In-Reply-To: <508916@nixpkgs.nixlore.dev>
References: <508916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508916/commits/034c50c55052e47bc4d9cdeed475937de34e9878
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

diff: https://github.com/nianeyna/ao3downloader/compare/v2026.2.0...v2026.4.2
---
 pkgs/by-name/ao/ao3downloader/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ao/ao3downloader/package.nix b/pkgs/by-name/ao/ao3downloader/package.nix
index 7cc0ad9f6be6..b65306338134 100644
--- a/pkgs/by-name/ao/ao3downloader/package.nix
+++ b/pkgs/by-name/ao/ao3downloader/package.nix
@@ -8,14 +8,14 @@
 # https://github.com/nianeyna/ao3downloader/blob/f8399bb8aca276ae7359157b90afd13925c90056/pyproject.toml#L8
 python312Packages.buildPythonApplication (finalAttrs: {
   pname = "ao3downloader";
-  version = "2026.2.0";
+  version = "2026.4.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "nianeyna";
     repo = "ao3downloader";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NrVzRYNxvy8LOvXy0/1go0wEQyLt56inu+f93UFX1CM=";
+    hash = "sha256-fxrNaApc+vfvQ6JvQBY5PurlCMe5ZapJFl+zbRp/k20=";
   };
 
   build-system = with python312Packages; [
