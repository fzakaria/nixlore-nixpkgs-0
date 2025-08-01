From: "randomdude16671" <randomdude16671@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] sesh: add randomdude to maintainers
Date: Fri, 01 Aug 2025 14:03:34 +0000
Message-ID: <430134.patch.41b4d676f2c1@nixpkgs.nixlore.dev>
In-Reply-To: <430134@nixpkgs.nixlore.dev>
References: <430134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430134/commits/41b4d676f2c1c4989839085029ee18b1bcccd39f
X-GitHub-Login: randomdude16671
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/sesh/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/se/sesh/package.nix b/pkgs/by-name/se/sesh/package.nix
index eda3938abb6a..fc0f7f57b9f5 100644
--- a/pkgs/by-name/se/sesh/package.nix
+++ b/pkgs/by-name/se/sesh/package.nix
@@ -34,6 +34,7 @@ buildGoModule rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       gwg313
+      randomdude
       t-monaghan
     ];
     mainProgram = "sesh";
