From: "Dan Callaghan" <dan.callaghan@morsemicro.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nomachine-client: add danc86 to maintainers, remove talyz
Date: Mon, 12 Oct 2026 21:57:58 +0000
Message-ID: <573400.patch.8bc17b75fe0f@nixpkgs.nixlore.dev>
In-Reply-To: <573400@nixpkgs.nixlore.dev>
References: <573400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573400/commits/8bc17b75fe0f78e2118054d340f205ab0053cd42
X-GitHub-Login: danc86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/nomachine-client/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/no/nomachine-client/package.nix b/pkgs/by-name/no/nomachine-client/package.nix
index e7a5a9be3510..4c3ad2d35d8c 100644
--- a/pkgs/by-name/no/nomachine-client/package.nix
+++ b/pkgs/by-name/no/nomachine-client/package.nix
@@ -104,7 +104,7 @@ stdenv.mkDerivation rec {
       url = "https://www.nomachine.com/licensing/nomachine-end-user-license-agreement";
       free = false;
     };
-    maintainers = with lib.maintainers; [ talyz ];
+    maintainers = with lib.maintainers; [ danc86 ];
     platforms = [
       "x86_64-linux"
       "i686-linux"
