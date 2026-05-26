From: "Arthur Ficial" <arti.ficial@fullstackoptimization.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] apfel-llm: add arthurficial as maintainer
Date: Tue, 26 May 2026 10:02:35 +0000
Message-ID: <524394.patch.ff7405a8d832@nixpkgs.nixlore.dev>
In-Reply-To: <524394@nixpkgs.nixlore.dev>
References: <524394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524394/commits/ff7405a8d832f0b54666640f1bc5128c073f110b
X-GitHub-Login: Arthur-Ficial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 4.8)
---
 pkgs/by-name/ap/apfel-llm/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ap/apfel-llm/package.nix b/pkgs/by-name/ap/apfel-llm/package.nix
index 17429d03f1c6..9bbf1068d986 100644
--- a/pkgs/by-name/ap/apfel-llm/package.nix
+++ b/pkgs/by-name/ap/apfel-llm/package.nix
@@ -44,6 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/Arthur-Ficial/apfel";
     changelog = "https://github.com/Arthur-Ficial/apfel/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ arthurficial ];
     platforms = [ "aarch64-darwin" ];
     mainProgram = "apfel";
     sourceProvenance = [
