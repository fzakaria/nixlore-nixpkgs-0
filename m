From: "undefined" <i@undefined.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] seaweedfs: 4.0.2 -> 4.0.5
Date: Tue, 09 Dec 2025 15:52:25 +0000
Message-ID: <469318.patch.976d1d446194@nixpkgs.nixlore.dev>
In-Reply-To: <469318@nixpkgs.nixlore.dev>
References: <469318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469318/commits/976d1d446194f7d0e8a372fbae7ed90f95be38f5
X-GitHub-Login: undefined-moe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seaweedfs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/se/seaweedfs/package.nix b/pkgs/by-name/se/seaweedfs/package.nix
index e57ea30553c9..b72571740214 100644
--- a/pkgs/by-name/se/seaweedfs/package.nix
+++ b/pkgs/by-name/se/seaweedfs/package.nix
@@ -11,16 +11,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "seaweedfs";
-  version = "4.02";
+  version = "4.05";
 
   src = fetchFromGitHub {
     owner = "seaweedfs";
     repo = "seaweedfs";
     tag = finalAttrs.version;
-    hash = "sha256-mkh4JyiI7B78+KCAjFqQbe6FYWgUH6eaNGzKlISudRg=";
+    hash = "sha256-R59I/xRr/JsRVfQGsZ5dzzQbpBOOCxhsr/q9QQ/Nang=";
   };
 
-  vendorHash = "sha256-VMhnozzS8JAUWvpkrxDGemHTmHwT63L4LotDoDJEWP0=";
+  vendorHash = "sha256-kTkEiUwUEXB3IPXW8LjdGSHXKGmes0rjueTNyf8Bgf0=";
 
   nativeBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ libredirect.hook ];
 
