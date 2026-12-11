From: "ztfang" <ztfang@univista-isg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mihomo-king: enable structured derivation attributes
Date: Fri, 11 Dec 2026 03:33:34 +0000
Message-ID: <600606.patch.921ecaa8f4e3@nixpkgs.nixlore.dev>
In-Reply-To: <600606@nixpkgs.nixlore.dev>
References: <600606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600606/commits/921ecaa8f4e3301bb5d30f3fd42a4482d3425f1a
X-GitHub-Login: jokergaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/mi/mihomo-king/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/mi/mihomo-king/package.nix b/pkgs/by-name/mi/mihomo-king/package.nix
index 135ff280ff54..615b8bb98a2a 100644
--- a/pkgs/by-name/mi/mihomo-king/package.nix
+++ b/pkgs/by-name/mi/mihomo-king/package.nix
@@ -10,6 +10,8 @@ buildGoModule (finalAttrs: {
   pname = "mihomo-king";
   version = "2.7.2";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "jokergaming";
     repo = "mihomo-king";
