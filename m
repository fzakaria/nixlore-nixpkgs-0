From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hickory-dns: Add changelog
Date: Mon, 24 Nov 2025 21:36:28 +0000
Message-ID: <464704.patch.4223f138fa90@nixpkgs.nixlore.dev>
In-Reply-To: <464704@nixpkgs.nixlore.dev>
References: <464704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464704/commits/4223f138fa90b204a34fa1b4ef4a0760fd601eec
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/hickory-dns/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/hi/hickory-dns/package.nix b/pkgs/by-name/hi/hickory-dns/package.nix
index 1a2ecbd1cb84..408a8b1d6f97 100644
--- a/pkgs/by-name/hi/hickory-dns/package.nix
+++ b/pkgs/by-name/hi/hickory-dns/package.nix
@@ -37,6 +37,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Rust based DNS client, server, and resolver";
     homepage = "https://hickory-dns.org/";
+    changelog = "https://github.com/hickory-dns/hickory-dns/releases/tag/v${finalAttrs.version}";
     maintainers = with lib.maintainers; [ colinsane ];
     platforms = lib.platforms.linux;
     license = with lib.licenses; [
