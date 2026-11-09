From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] firecracker: add iamanaws as maintainer
Date: Mon, 09 Nov 2026 19:12:03 +0000
Message-ID: <585649.patch.04fca002b4c0@nixpkgs.nixlore.dev>
In-Reply-To: <585649@nixpkgs.nixlore.dev>
References: <585649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585649/commits/04fca002b4c0687bcc5fad0868fedaaa28d75dc5
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/firecracker/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fi/firecracker/package.nix b/pkgs/by-name/fi/firecracker/package.nix
index 1bc137957c60..b2aa78af27be 100644
--- a/pkgs/by-name/fi/firecracker/package.nix
+++ b/pkgs/by-name/fi/firecracker/package.nix
@@ -105,6 +105,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.asl20;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
+      iamanaws
       usertam
       thoughtpolice
       qjoly
