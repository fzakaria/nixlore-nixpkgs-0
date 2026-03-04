From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] home-assistant: use caldav_2
Date: Wed, 04 Mar 2026 00:34:25 +0000
Message-ID: <496405.patch.9f8581edf1cb@nixpkgs.nixlore.dev>
In-Reply-To: <496405@nixpkgs.nixlore.dev>
References: <496405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496405/commits/9f8581edf1cb23f7bc11013c03eab04acb938886
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index e930d470b54a..ec971815ffd5 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -86,6 +86,8 @@ let
         ];
       });
 
+      caldav = self.caldav_2;
+
       gspread = super.gspread.overridePythonAttrs (oldAttrs: rec {
         version = "5.12.4";
         src = fetchFromGitHub {
