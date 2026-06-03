From: "Tiantian Li" <i@arcohol.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nrfutil: remove nrfutil-completion
Date: Wed, 03 Jun 2026 15:44:26 +0000
Message-ID: <527637.patch.b7eba5882565@nixpkgs.nixlore.dev>
In-Reply-To: <527637@nixpkgs.nixlore.dev>
References: <527637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527637/commits/b7eba58825657f9213c2cfeaa5889aeb42334e02
X-GitHub-Login: Arcohol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nr/nrfutil/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/nr/nrfutil/package.nix b/pkgs/by-name/nr/nrfutil/package.nix
index 19a0c847eaa7..ffc64c74681a 100644
--- a/pkgs/by-name/nr/nrfutil/package.nix
+++ b/pkgs/by-name/nr/nrfutil/package.nix
@@ -90,7 +90,6 @@ let
       (
         [
           "nrfutil"
-          "nrfutil-completion"
         ]
         ++ extensions
       );
