From: "Jack Rosenberg" <mail@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fosrl-newt: enable __structuredAttrs
Date: Tue, 14 Apr 2026 10:19:24 +0000
Message-ID: <509882.patch.cc32c4c44bfc@nixpkgs.nixlore.dev>
In-Reply-To: <509882@nixpkgs.nixlore.dev>
References: <509882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509882/commits/cc32c4c44bfcadef4aca85dc491b741b586ff1bf
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/fosrl-newt/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fo/fosrl-newt/package.nix b/pkgs/by-name/fo/fosrl-newt/package.nix
index 4e7099f57b9f..cd02adca68f6 100644
--- a/pkgs/by-name/fo/fosrl-newt/package.nix
+++ b/pkgs/by-name/fo/fosrl-newt/package.nix
@@ -34,6 +34,8 @@ buildGoModule (finalAttrs: {
 
   passthru.updateScript = nix-update-script { };
 
+  __structuredAttrs = true;
+
   meta = {
     # Networking failures in tests, even with __darwinAllowLocalNetworking on
     # and sandbox disabled.
