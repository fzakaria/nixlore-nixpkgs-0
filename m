From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] changelogger: add hythera as maintainer
Date: Thu, 15 Jan 2026 15:35:47 +0000
Message-ID: <480399.patch.94d3e26d63f3@nixpkgs.nixlore.dev>
In-Reply-To: <480399@nixpkgs.nixlore.dev>
References: <480399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480399/commits/94d3e26d63f367d67cc1d01bff719b929098d677
X-GitHub-Login: FrostCoreAlt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 624c40579e612d287b134dbd0f62feea24124d30)
---
 pkgs/by-name/ch/changelogger/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ch/changelogger/package.nix b/pkgs/by-name/ch/changelogger/package.nix
index deacb100c080..64d3dd1fb480 100644
--- a/pkgs/by-name/ch/changelogger/package.nix
+++ b/pkgs/by-name/ch/changelogger/package.nix
@@ -47,6 +47,6 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/MarkusFreitag/changelogger";
     license = lib.licenses.mit;
     mainProgram = "changelogger";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ hythera ];
   };
 })
