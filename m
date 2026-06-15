From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.mypyllant: mark broken
Date: Mon, 15 Jun 2026 04:49:55 +0000
Message-ID: <531875.patch.866e52bc21b3@nixpkgs.nixlore.dev>
In-Reply-To: <531875@nixpkgs.nixlore.dev>
References: <531875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531875/commits/866e52bc21b3835469292b1bc7890fdcf4a4ce9d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/mypyllant/package.nix       | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/home-assistant/custom-components/mypyllant/package.nix b/pkgs/servers/home-assistant/custom-components/mypyllant/package.nix
index 7d1e88102d05..62f7eb5b230a 100644
--- a/pkgs/servers/home-assistant/custom-components/mypyllant/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/mypyllant/package.nix
@@ -43,6 +43,7 @@ buildHomeAssistantComponent rec {
   ];
 
   meta = {
+    broken = true;
     description = "Unofficial Home Assistant integration for interacting with myVAILLANT";
     changelog = "https://github.com/signalkraft/mypyllant-component/releases/tag/${src.tag}";
     homepage = "https://github.com/signalkraft/mypyllant-component";
