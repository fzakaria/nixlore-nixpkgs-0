From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jd-diff-patch: exclude web UI
Date: Sun, 25 Oct 2026 14:59:00 +0000
Message-ID: <578838.patch.e493a4c5ffa2@nixpkgs.nixlore.dev>
In-Reply-To: <578838@nixpkgs.nixlore.dev>
References: <578838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578838/commits/e493a4c5ffa223f6eab0ed489ca855b434ee7cb2
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
Claude-Session: https://claude.ai/code/session_015HBu8nx6hF1s4JaR6hhLHk
---
 pkgs/by-name/jd/jd-diff-patch/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/jd/jd-diff-patch/package.nix b/pkgs/by-name/jd/jd-diff-patch/package.nix
index 2f1f720d4127..d335c7e6aab7 100644
--- a/pkgs/by-name/jd/jd-diff-patch/package.nix
+++ b/pkgs/by-name/jd/jd-diff-patch/package.nix
@@ -21,6 +21,7 @@ buildGoModule (finalAttrs: {
   excludedPackages = [
     "gae"
     "pack"
+    "web/ui"
   ];
 
   vendorHash = "sha256-qo5yG7DqScC4/bU7vWEKLqTZ/j+QMTg2vpl3WHjxLUI=";
