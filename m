From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/23] dogdns: Add matthiasbeyer as maintainer
Date: Thu, 25 Dec 2025 12:02:13 +0000
Message-ID: <474084.patch.0a0938d490a3@nixpkgs.nixlore.dev>
In-Reply-To: <474084@nixpkgs.nixlore.dev>
References: <474084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474084/commits/0a0938d490a3ff9d3fa67482d7a20c79d9f7ca34
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/by-name/do/dogdns/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/do/dogdns/package.nix b/pkgs/by-name/do/dogdns/package.nix
index dae372c049a7..5601dfee0957 100644
--- a/pkgs/by-name/do/dogdns/package.nix
+++ b/pkgs/by-name/do/dogdns/package.nix
@@ -64,7 +64,7 @@ rustPlatform.buildRustPackage {
     description = "Command-line DNS client";
     homepage = "https://dns.lookup.dog";
     license = lib.licenses.eupl12;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.matthiasbeyer ];
     mainProgram = "dog";
   };
 }
