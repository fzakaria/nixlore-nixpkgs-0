From: "stevelr" <stevelr.git@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] extra-container: add stevelr to maintainers, remove erikarvstedt
Date: Tue, 13 Oct 2026 21:55:51 +0000
Message-ID: <573790.patch.409fd4d377a0@nixpkgs.nixlore.dev>
In-Reply-To: <573790@nixpkgs.nixlore.dev>
References: <573790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573790/commits/409fd4d377a0c5a8c466b449f97ba1999201a22f
X-GitHub-Login: stevelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Background:
  - previous maintainer's last commit (2025-12-19) b450bdb24fca1076973c852d87bcb49b8eb5fd49
    https://github.com/erikarvstedt/extra-container/commits/master/
  - erikarvstedt/extra-container has been broken since nixos-unstable April 2026 and is incompatible with nixos-26.05.
  - PR (2026-04-28) by stevelr fixes breakage in nixos-26.05 and nixos-unstable since. No response from original maintainer in ~6 mos. https://github.com/erikarvstedt/extra-container/pull/41
  - Issue (2026-09-19) stevelr offered to be co-maintainer or take over maintenance. No response from original maintainer. https://github.com/erikarvstedt/extra-container/issues/43

Signed-off-by: stevelr <stevelr.git@pm.me>
---
 pkgs/by-name/ex/extra-container/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ex/extra-container/package.nix b/pkgs/by-name/ex/extra-container/package.nix
index 804fc0c3bf16..f9d44f813e7d 100644
--- a/pkgs/by-name/ex/extra-container/package.nix
+++ b/pkgs/by-name/ex/extra-container/package.nix
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/erikarvstedt/extra-container/blob/${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.mit;
     platforms = lib.platforms.linux;
-    maintainers = [ lib.maintainers.erikarvstedt ];
+    maintainers = [ lib.maintainers.stevelr ];
     mainProgram = "extra-container";
   };
 })
