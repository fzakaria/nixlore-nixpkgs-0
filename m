From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wails: enable structuredAttrs
Date: Fri, 30 Oct 2026 09:41:19 +0000
Message-ID: <580897.patch.3572f0a3dad4@nixpkgs.nixlore.dev>
In-Reply-To: <580897@nixpkgs.nixlore.dev>
References: <580897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580897/commits/3572f0a3dad4a77bf2d52597cb9787428e680c94
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wails/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/wa/wails/package.nix b/pkgs/by-name/wa/wails/package.nix
index f27183644ecf..4a18c82a7cae 100644
--- a/pkgs/by-name/wa/wails/package.nix
+++ b/pkgs/by-name/wa/wails/package.nix
@@ -18,6 +18,8 @@ buildGoModule (finalAttrs: {
   pname = "wails";
   version = "2.16.0";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "wailsapp";
     repo = "wails";
