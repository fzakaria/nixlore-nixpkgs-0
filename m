From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] libnvme: specify meta.changelog
Date: Sun, 27 Sep 2026 20:41:02 +0000
Message-ID: <567637.patch.e2f1452b60e0@nixpkgs.nixlore.dev>
In-Reply-To: <567637@nixpkgs.nixlore.dev>
References: <567637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567637/commits/e2f1452b60e0c59a60014b6896fc2a5076b08e3a
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libnvme/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/libnvme/package.nix b/pkgs/by-name/li/libnvme/package.nix
index 55f0eb07546b..ae6dd9e7def1 100644
--- a/pkgs/by-name/li/libnvme/package.nix
+++ b/pkgs/by-name/li/libnvme/package.nix
@@ -74,6 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "C Library for NVM Express on Linux";
     homepage = "https://github.com/linux-nvme/libnvme";
+    changelog = "https://github.com/linux-nvme/libnvme/releases/tag/${finalAttrs.src.tag}";
     maintainers = with lib.maintainers; [ vifino ];
     license = with lib.licenses; [ lgpl21Plus ];
     platforms = lib.platforms.linux;
