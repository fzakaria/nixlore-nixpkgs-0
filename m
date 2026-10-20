From: "Fabrice Marguerie" <2544998+metafab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] otel-gui: declare package maintainer
Date: Tue, 20 Oct 2026 23:38:20 +0000
Message-ID: <576596.patch.26d70694d47e@nixpkgs.nixlore.dev>
In-Reply-To: <576596@nixpkgs.nixlore.dev>
References: <576596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576596/commits/26d70694d47e2bb5d7b6bcecd9d277f04c34f9e8
X-GitHub-Login: metafab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: GitHub Copilot (gpt-6-luna)

Co-authored-by: Copilot <223556219+Copilot@users.noreply.github.com>
---
 pkgs/by-name/ot/otel-gui/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ot/otel-gui/package.nix b/pkgs/by-name/ot/otel-gui/package.nix
index 1c0d40248e1b..d7b4a3ff7fcb 100644
--- a/pkgs/by-name/ot/otel-gui/package.nix
+++ b/pkgs/by-name/ot/otel-gui/package.nix
@@ -67,6 +67,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     description = "Lightweight OpenTelemetry viewer for traces, logs, and metrics";
     homepage = "https://github.com/metafab/otel-gui";
     license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ metafab ];
     mainProgram = "otel-gui";
     platforms = [
       "x86_64-linux"
