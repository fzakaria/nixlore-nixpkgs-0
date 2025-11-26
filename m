From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] subfinder: add changelog to meta
Date: Wed, 26 Nov 2025 03:50:54 +0000
Message-ID: <465145.patch.ae2daf9cb7e8@nixpkgs.nixlore.dev>
In-Reply-To: <465145@nixpkgs.nixlore.dev>
References: <465145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465145/commits/ae2daf9cb7e8dfce63e5477cf02d5adbbbe6b2e5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/subfinder/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/su/subfinder/package.nix b/pkgs/by-name/su/subfinder/package.nix
index e985d6bce584..dad6fc2dc603 100644
--- a/pkgs/by-name/su/subfinder/package.nix
+++ b/pkgs/by-name/su/subfinder/package.nix
@@ -39,6 +39,7 @@ buildGoModule rec {
       useful for bug bounties and safe for penetration testing.
     '';
     homepage = "https://github.com/projectdiscovery/subfinder";
+    changelog = "https://github.com/projectdiscovery/subfinder/releases/tag/${src.tag}";
     license = licenses.mit;
     maintainers = with maintainers; [
       fpletz
