From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/40] home-assistant-custom-components.mypyllant: 0.9.17 -> 0.9.18
Date: Tue, 21 Jul 2026 19:09:51 +0000
Message-ID: <544312.patch.678578b4727a@nixpkgs.nixlore.dev>
In-Reply-To: <544312@nixpkgs.nixlore.dev>
References: <544312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544312/commits/678578b4727aa3ac2c0a453163de9f4899c3f0b4
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/signalkraft/mypyllant-component/compare/v0.9.17...v0.9.18

Changelog: https://github.com/signalkraft/mypyllant-component/releases/tag/v0.9.18
---
 .../home-assistant/custom-components/mypyllant/package.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/mypyllant/package.nix b/pkgs/servers/home-assistant/custom-components/mypyllant/package.nix
index 6d474ff2c305..12c6360210a1 100644
--- a/pkgs/servers/home-assistant/custom-components/mypyllant/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/mypyllant/package.nix
@@ -19,13 +19,13 @@
 buildHomeAssistantComponent rec {
   owner = "signalkraft";
   domain = "mypyllant";
-  version = "0.9.17";
+  version = "0.9.18";
 
   src = fetchFromGitHub {
     owner = "signalkraft";
     repo = "mypyllant-component";
     tag = "v${version}";
-    hash = "sha256-OUNWju1g3vBjrUd/ZzQCMS08PWUyQUMnUkqElss9KaQ=";
+    hash = "sha256-7huCAslbm5CLzArYMzSGkKPHlQoX6Qc0WLuv7e6OYLQ=";
   };
 
   dependencies = [
