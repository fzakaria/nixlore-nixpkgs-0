From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ollama: enable __structuredAttrs
Date: Fri, 27 Nov 2026 18:19:30 +0000
Message-ID: <594289.patch.7fde355a4c18@nixpkgs.nixlore.dev>
In-Reply-To: <594289@nixpkgs.nixlore.dev>
References: <594289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594289/commits/7fde355a4c18e900b4f72a39b16b1367f9c39040
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ol/ollama/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
index 29b81997a140..5363c9ff6edd 100644
--- a/pkgs/by-name/ol/ollama/package.nix
+++ b/pkgs/by-name/ol/ollama/package.nix
@@ -155,6 +155,8 @@ goBuild (finalAttrs: {
   pname = "ollama";
   version = "0.40.18";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "ollama";
     repo = "ollama";
