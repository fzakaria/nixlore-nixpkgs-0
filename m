From: "Dionysis Grigoropoulos" <dgrig@erethon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus: Remove promqltest development binary
Date: Fri, 16 Oct 2026 08:19:00 +0000
Message-ID: <574757.patch.4cffa6291642@nixpkgs.nixlore.dev>
In-Reply-To: <574757@nixpkgs.nixlore.dev>
References: <574757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574757/commits/4cffa62916423047788697422db929c4c791f9f1
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This saves ~14mb in the output size.
---
 pkgs/by-name/pr/prometheus/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pr/prometheus/package.nix b/pkgs/by-name/pr/prometheus/package.nix
index dc63f695a9fb..37de166e1300 100644
--- a/pkgs/by-name/pr/prometheus/package.nix
+++ b/pkgs/by-name/pr/prometheus/package.nix
@@ -126,6 +126,7 @@ buildGoModule (finalAttrs: {
   excludedPackages = [
     "documentation/prometheus-mixin"
     "internal/tools"
+    "promql/promqltest/cmd/migrate"
     "web/ui/mantine-ui/src/promql/tools"
   ];
 
