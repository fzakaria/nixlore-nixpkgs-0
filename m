From: "eveeifyeve" <88671402+Eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ci/OWNERS: add nim team to relevant files
Date: Wed, 12 Nov 2025 08:16:51 +0000
Message-ID: <460881.patch.7b95bb06fb40@nixpkgs.nixlore.dev>
In-Reply-To: <460881@nixpkgs.nixlore.dev>
References: <460881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460881/commits/7b95bb06fb409fba7b63eaffd2a31628cde792df
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/OWNERS | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/ci/OWNERS b/ci/OWNERS
index 6edaa4beab9d..313d06bd321e 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -512,3 +512,9 @@ pkgs/by-name/te/teleport*     @arianvp @justinas @sigma @tomberek @freezeboy @te
 
 # Warp-terminal
 pkgs/by-name/wa/warp-terminal/  @emilytrau @imadnyc @FlameFlag @johnrtitor
+
+# Nim
+/doc/languages-frameworks/nim.section.md  @NixOS/nim
+/pkgs/build-support/build-nim-package.nix @NixOS/nim
+/pkgs/build-support/build-nim-sbom.nix    @NixOS/nim
+/pkgs/top-level/nim-overrides.nix         @NixOS/nim
