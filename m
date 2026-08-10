From: "phluxjr" <185956030+phluxjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] confy-tui: v3.0.0 -> v3.1.0
Date: Mon, 10 Aug 2026 12:50:01 +0000
Message-ID: <551134.patch.6a00d9247f72@nixpkgs.nixlore.dev>
In-Reply-To: <551134@nixpkgs.nixlore.dev>
References: <551134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551134/commits/6a00d9247f72322a8c888f2cbd7f423ac5658603
X-GitHub-Login: phluxjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/confy-tui/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/confy-tui/package.nix b/pkgs/by-name/co/confy-tui/package.nix
index 683b2837d355..6fe693256457 100644
--- a/pkgs/by-name/co/confy-tui/package.nix
+++ b/pkgs/by-name/co/confy-tui/package.nix
@@ -20,7 +20,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   postInstall = ''
     install -Dm644 confy.1 $out/share/man/man1/confy.1
   '';
-
+  # this comment was added to force a ci retrigger. you can ignore this comment
   meta = {
     description = "config manager tui for linux/unix systems";
     homepage = "https://github.com/phluxjr/confy";
