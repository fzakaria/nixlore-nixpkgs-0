From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] _1password-cli: add maintainer iedame
Date: Fri, 24 Oct 2025 05:05:11 +0000
Message-ID: <455123.patch.31effc85fb9d@nixpkgs.nixlore.dev>
In-Reply-To: <455123@nixpkgs.nixlore.dev>
References: <455123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455123/commits/31effc85fb9d5eda73f3d4977b66c90828adccd3
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_1/_1password-cli/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/_1/_1password-cli/package.nix b/pkgs/by-name/_1/_1password-cli/package.nix
index 203aac1dbe54..67ea511875f7 100644
--- a/pkgs/by-name/_1/_1password-cli/package.nix
+++ b/pkgs/by-name/_1/_1password-cli/package.nix
@@ -93,6 +93,7 @@ stdenv.mkDerivation {
     maintainers = with lib.maintainers; [
       joelburget
       khaneliman
+      iedame
     ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.unfree;
