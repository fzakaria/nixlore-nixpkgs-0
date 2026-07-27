From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] keychain: update project homepage
Date: Mon, 27 Jul 2026 17:47:41 +0000
Message-ID: <546371.patch.bf8aa87ac7f9@nixpkgs.nixlore.dev>
In-Reply-To: <546371@nixpkgs.nixlore.dev>
References: <546371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546371/commits/bf8aa87ac7f946367530db5415b494a03ebc9034
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keychain/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ke/keychain/package.nix b/pkgs/by-name/ke/keychain/package.nix
index bc52d938f387..70426df2dd03 100644
--- a/pkgs/by-name/ke/keychain/package.nix
+++ b/pkgs/by-name/ke/keychain/package.nix
@@ -65,7 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
       for remote cron jobs to securely "hook in" to a long-running ssh-agent
       process, allowing your scripts to take advantage of key-based logins.
     '';
-    homepage = "https://www.funtoo.org/Keychain";
+    homepage = "https://kernel-seeds.org/projects/keychain/";
     license = lib.licenses.gpl2Only;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ sigma ];
