From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rabbitmqadmin-ng: 2.33.0 -> 2.35.0
Date: Thu, 27 Aug 2026 20:21:51 +0000
Message-ID: <557154.patch.364cec445189@nixpkgs.nixlore.dev>
In-Reply-To: <557154@nixpkgs.nixlore.dev>
References: <557154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557154/commits/364cec44518903ce330bede78aa17027156b6232
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rabbitmqadmin-ng/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/rabbitmqadmin-ng/package.nix b/pkgs/by-name/ra/rabbitmqadmin-ng/package.nix
index a26d7deadec3..f32b26aa309a 100644
--- a/pkgs/by-name/ra/rabbitmqadmin-ng/package.nix
+++ b/pkgs/by-name/ra/rabbitmqadmin-ng/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rabbitmqadmin-ng";
-  version = "2.33.0";
+  version = "2.35.0";
 
   src = fetchFromGitHub {
     owner = "rabbitmq";
     repo = "rabbitmqadmin-ng";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GLpWOdXip7QeQWyp77ncXJvKMrxJLqW3gaxHwrEc9Ng=";
+    hash = "sha256-zDmGVfTulIsg26UCccWPAKH4Q10l0PJgdFXy2zY0Ong=";
   };
 
-  cargoHash = "sha256-VDPyBm0v2DZEXpEbOMwbrvBvjELHEzRAgTJnm3MRrVY=";
+  cargoHash = "sha256-U3RKgvH+i82HOc+PttTDCF1+mhT/zkzAkHylNZw1o0c=";
 
   buildInputs = [ openssl ];
   nativeBuildInputs = [ pkg-config ];
