From: "novalkun" <43009254+novalkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] genact: add novalkun to maintainers
Date: Tue, 15 Sep 2026 13:35:00 +0000
Message-ID: <563585.patch.e78a70f4bd55@nixpkgs.nixlore.dev>
In-Reply-To: <563585@nixpkgs.nixlore.dev>
References: <563585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563585/commits/e78a70f4bd5563a82c0d9753e3ecfc78231374b4
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/genact/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ge/genact/package.nix b/pkgs/by-name/ge/genact/package.nix
index 4d23549a9005..9a84d046c057 100644
--- a/pkgs/by-name/ge/genact/package.nix
+++ b/pkgs/by-name/ge/genact/package.nix
@@ -36,7 +36,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/svenstaro/genact";
     changelog = "https://github.com/svenstaro/genact/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.novalkun ];
     mainProgram = "genact";
   };
 })
