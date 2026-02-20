From: "Ming-Chuan" <ming@culpring.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] krita: 5.2.14 -> 5.2.15
Date: Fri, 20 Feb 2026 07:55:48 +0000
Message-ID: <492401.patch.fee9a28319c5@nixpkgs.nixlore.dev>
In-Reply-To: <492401@nixpkgs.nixlore.dev>
References: <492401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492401/commits/fee9a28319c5074583a5afa544952e6922f6aa07
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b83caa07ce610927cc9fbdb1fefd69b23ce18486)
---
 pkgs/by-name/kr/krita/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/kr/krita/default.nix b/pkgs/by-name/kr/krita/default.nix
index c125d04f544f..6193e97e363f 100644
--- a/pkgs/by-name/kr/krita/default.nix
+++ b/pkgs/by-name/kr/krita/default.nix
@@ -1,7 +1,7 @@
 { callPackage, ... }:
 
 callPackage ./generic.nix {
-  version = "5.2.14";
+  version = "5.2.15";
   kde-channel = "stable";
-  hash = "sha256-VWkAcmwv8U5g97rB6OkVAQDyzZJmnKXcdKxYUe+sKIc=";
+  hash = "sha256-m5T4Qh2XZ8KU3vWY+xBwfd5usje67KJZBmn7DUuQOzk=";
 }
