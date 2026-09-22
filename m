From: =?utf-8?q?Iv=C3=A1n_SZKIBA?= <szkiba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] xk6: fix homepage and description
Date: Tue, 22 Sep 2026 13:16:25 +0000
Message-ID: <565840.patch.94bb08a8bb57@nixpkgs.nixlore.dev>
In-Reply-To: <565840@nixpkgs.nixlore.dev>
References: <565840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565840/commits/94bb08a8bb578d11e836d8b26e694f2c9d20ba84
X-GitHub-Login: szkiba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xk6 is a Grafana build tool for k6, not k6 itself — k6.io is the
homepage of the k6 project, not xk6's. Point it at xk6's own repo
instead.

Also replace the paraphrased description with xk6's actual GitHub
repo description, "k6 extension development toolbox".

Assisted-by: Claude Code (claude-sonnet-5)
---
 pkgs/by-name/xk/xk6/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xk/xk6/package.nix b/pkgs/by-name/xk/xk6/package.nix
index f761900138cb..e7982fdfaa09 100644
--- a/pkgs/by-name/xk/xk6/package.nix
+++ b/pkgs/by-name/xk/xk6/package.nix
@@ -40,9 +40,9 @@ buildGoModule rec {
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    description = "Build k6 with extensions";
+    description = "k6 extension development toolbox";
     mainProgram = "xk6";
-    homepage = "https://k6.io/";
+    homepage = "https://github.com/grafana/xk6";
     changelog = "https://github.com/grafana/xk6/releases/tag/v${version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ szkiba ];
