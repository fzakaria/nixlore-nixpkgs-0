From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.fellow: 0-unstable-2025-10-21 -> 0-unstable-2026-01-11
Date: Tue, 13 Jan 2026 06:11:15 +0000
Message-ID: <479582.patch.1e05b77785c9@nixpkgs.nixlore.dev>
In-Reply-To: <479582@nixpkgs.nixlore.dev>
References: <479582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479582/commits/1e05b77785c9271bef156a7efb99d7bfdb8c0074
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/fellow/package.nix     | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/fellow/package.nix b/pkgs/servers/home-assistant/custom-components/fellow/package.nix
index a4ec793a3f31..31ff24b090f3 100644
--- a/pkgs/servers/home-assistant/custom-components/fellow/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/fellow/package.nix
@@ -10,13 +10,13 @@
 buildHomeAssistantComponent {
   owner = "NewsGuyTor";
   domain = "fellow";
-  version = "0-unstable-2025-10-21";
+  version = "0-unstable-2026-01-11";
 
   src = fetchFromGitHub {
     owner = "NewsGuyTor";
     repo = "FellowAiden-HomeAssistant";
-    rev = "c801347b9654dc469fa6b446a4e7fd88071d318e";
-    hash = "sha256-UZgNJGI3em5PluL5u7k0pEH8fGUYinoWSJjVAhuulSo=";
+    rev = "3a999d0e761fa1e791339753d3ccc9938adf27f6";
+    hash = "sha256-2sR8LQsV+qXrmuhr2uKuzBhM6G9IySJVA/UjRr4crDQ=";
   };
 
   passthru.updateScript = unstableGitUpdater { };
