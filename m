From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lima: enable structuredAttrs
Date: Wed, 04 Nov 2026 18:40:06 +0000
Message-ID: <583283.patch.ee35c1363da7@nixpkgs.nixlore.dev>
In-Reply-To: <583283@nixpkgs.nixlore.dev>
References: <583283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583283/commits/ee35c1363da7a58218611aeddad9f63cbbca746b
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lima/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/lima/package.nix b/pkgs/by-name/li/lima/package.nix
index c998ae4731b6..093f3639d10e 100644
--- a/pkgs/by-name/li/lima/package.nix
+++ b/pkgs/by-name/li/lima/package.nix
@@ -28,6 +28,8 @@ buildGoModule (finalAttrs: {
 
   inherit (source) version src vendorHash;
 
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     makeWrapper
     installShellFiles
