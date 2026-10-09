From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] zond: use checkFlags instead of checkFlagsArray
Date: Fri, 09 Oct 2026 12:13:05 +0000
Message-ID: <572105.patch.9b8598107208@nixpkgs.nixlore.dev>
In-Reply-To: <572105@nixpkgs.nixlore.dev>
References: <572105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572105/commits/9b8598107208f53fdd5a66a9aa3d69f42b3f8fd9
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zo/zond/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/zo/zond/package.nix b/pkgs/by-name/zo/zond/package.nix
index 7ae737258d41..5f2887f9c2d9 100644
--- a/pkgs/by-name/zo/zond/package.nix
+++ b/pkgs/by-name/zo/zond/package.nix
@@ -26,7 +26,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [ libpcap ];
 
-  checkFlagsArray = [
+  checkFlags = [
     # Test requires raw socket/packet capture
     "--skip=the_reason_flag_shows_the_packet_behind_a_verdict"
   ];
