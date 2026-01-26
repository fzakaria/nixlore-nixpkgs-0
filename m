From: "Wael Nasreddine" <wael.nasreddine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ncps: fix ncps --version
Date: Mon, 26 Jan 2026 07:53:59 +0000
Message-ID: <483896.patch.34ef3497e5bc@nixpkgs.nixlore.dev>
In-Reply-To: <483896@nixpkgs.nixlore.dev>
References: <483896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483896/commits/34ef3497e5bca3fdade3ad043bb2f43316b39e14
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nc/ncps/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/nc/ncps/package.nix b/pkgs/by-name/nc/ncps/package.nix
index f4ae9e296cb7..ba228bc5c248 100644
--- a/pkgs/by-name/nc/ncps/package.nix
+++ b/pkgs/by-name/nc/ncps/package.nix
@@ -45,7 +45,7 @@ let
     vendorHash = "sha256-nnt4HIG4Fs7RhHjVb7mYJ39UgvFKc46Cu42cURMmr1s=";
 
     ldflags = [
-      "-X github.com/kalbasit/ncps/cmd.Version=v${finalAttrs.version}"
+      "-X github.com/kalbasit/ncps/pkg/ncps.Version=v${finalAttrs.version}"
     ];
 
     subPackages = [ "." ];
