From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] grafana: Update mainProgram per deprecation warning
Date: Fri, 28 Nov 2025 15:48:08 +0000
Message-ID: <465967.patch.0f7ef912bcc7@nixpkgs.nixlore.dev>
In-Reply-To: <465967@nixpkgs.nixlore.dev>
References: <465967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465967/commits/0f7ef912bcc77b7a7cc7f8c8a24934923cfd3b46
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/grafana/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/monitoring/grafana/default.nix b/pkgs/servers/monitoring/grafana/default.nix
index c4075ff4149b..ae21474d2074 100644
--- a/pkgs/servers/monitoring/grafana/default.nix
+++ b/pkgs/servers/monitoring/grafana/default.nix
@@ -168,6 +168,6 @@ buildGoModule (finalAttrs: {
       "aarch64-linux"
       "aarch64-darwin"
     ];
-    mainProgram = "grafana-server";
+    mainProgram = "grafana";
   };
 })
