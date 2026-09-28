From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/16] matrix-continuwuity_latest: enable structuredAttrs
Date: Mon, 28 Sep 2026 08:07:49 +0000
Message-ID: <567772.patch.73c68ad3f5ac@nixpkgs.nixlore.dev>
In-Reply-To: <567772@nixpkgs.nixlore.dev>
References: <567772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567772/commits/73c68ad3f5acb7ce80eac13e970de188eb268d42
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: package not in unstable
---
 pkgs/by-name/ma/matrix-continuwuity_latest/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ma/matrix-continuwuity_latest/package.nix b/pkgs/by-name/ma/matrix-continuwuity_latest/package.nix
index 0b3e4e2e438d..7e599477499d 100644
--- a/pkgs/by-name/ma/matrix-continuwuity_latest/package.nix
+++ b/pkgs/by-name/ma/matrix-continuwuity_latest/package.nix
@@ -19,6 +19,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "matrix-continuwuity";
   version = "26.9.1";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitea {
     domain = "forgejo.ellis.link";
     owner = "continuwuation";
