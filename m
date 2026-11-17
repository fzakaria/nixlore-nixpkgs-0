From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] phpExtensions.protobuf: 3.21.9 -> 5.36.2
Date: Tue, 17 Nov 2026 15:26:40 +0000
Message-ID: <589556.patch.6245a24751f1@nixpkgs.nixlore.dev>
In-Reply-To: <589556@nixpkgs.nixlore.dev>
References: <589556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589556/commits/6245a24751f10d06d03b51f1b72254725fa1b6fb
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/protobuf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/php-packages/protobuf/default.nix b/pkgs/development/php-packages/protobuf/default.nix
index 0f01a754e237..62126554dce0 100644
--- a/pkgs/development/php-packages/protobuf/default.nix
+++ b/pkgs/development/php-packages/protobuf/default.nix
@@ -8,8 +8,8 @@
 buildPecl {
   pname = "protobuf";
 
-  version = "3.21.9";
-  sha256 = "05zlq9k6c45wj1286850nl31024ik158jnj1f5kskr1pchknnsf3";
+  version = "5.36.2";
+  sha256 = "sha256-8KF8Z94p3w+w5SFaOB35sVUSXhrOYlLdYXvxa0GU3Vs=";
 
   buildInputs = [ pcre2 ];
 
