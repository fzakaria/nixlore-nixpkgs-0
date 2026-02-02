From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] msmtp: set pname
Date: Mon, 02 Feb 2026 20:15:01 +0000
Message-ID: <486371.patch.e56456adebbd@nixpkgs.nixlore.dev>
In-Reply-To: <486371@nixpkgs.nixlore.dev>
References: <486371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486371/commits/e56456adebbdca3064bb89bafef4e32ba186f270
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ms/msmtp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ms/msmtp/package.nix b/pkgs/by-name/ms/msmtp/package.nix
index f1ce73f1f959..fd0cd9a9e1f5 100644
--- a/pkgs/by-name/ms/msmtp/package.nix
+++ b/pkgs/by-name/ms/msmtp/package.nix
@@ -158,7 +158,7 @@ let
 in
 if withScripts then
   symlinkJoin {
-    name = "msmtp-${version}";
+    pname = "msmtp";
     inherit version meta;
     paths = [
       binaries
