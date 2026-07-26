From: "Lisa Scheers" <lisa@scheers.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] freenet-core: add LisaScheers as maintainer
Date: Sun, 26 Jul 2026 01:14:23 +0000
Message-ID: <545814.patch.32513bb094f5@nixpkgs.nixlore.dev>
In-Reply-To: <545814@nixpkgs.nixlore.dev>
References: <545814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545814/commits/32513bb094f5f1efa017de07283b7119616b0b42
X-GitHub-Login: LisaScheers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-5)
---
 pkgs/by-name/fr/freenet-core/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fr/freenet-core/package.nix b/pkgs/by-name/fr/freenet-core/package.nix
index aa8182410822..fa3ec386d8e7 100644
--- a/pkgs/by-name/fr/freenet-core/package.nix
+++ b/pkgs/by-name/fr/freenet-core/package.nix
@@ -47,7 +47,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     donationPage = "https://freenet.org/donate/";
     changelog = "https://github.com/freenet/freenet-core/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.agpl3Only;
-    maintainers = [ lib.maintainers.skyesoss ];
+    maintainers = [
+      lib.maintainers.skyesoss
+      lib.maintainers.LisaScheers
+    ];
     mainProgram = "freenet";
     inherit (rustc.meta) platforms;
   };
