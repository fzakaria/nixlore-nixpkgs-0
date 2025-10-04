From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] strawberry: build with spotify support
Date: Sat, 04 Oct 2025 18:36:32 +0000
Message-ID: <448592.patch.a1e7a744f985@nixpkgs.nixlore.dev>
In-Reply-To: <448592@nixpkgs.nixlore.dev>
References: <448592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448592/commits/a1e7a744f9855ea8af6922f972a6f640b6eaa34e
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/strawberry/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/st/strawberry/package.nix b/pkgs/by-name/st/strawberry/package.nix
index 0196bd5fe1fc..8450c8d539d9 100644
--- a/pkgs/by-name/st/strawberry/package.nix
+++ b/pkgs/by-name/st/strawberry/package.nix
@@ -86,6 +86,7 @@ stdenv.mkDerivation (finalAttrs: {
     gst-plugins-base
     gst-plugins-good
     gst-plugins-ugly
+    gst-plugins-rs
     gstreamer
   ]);
 
