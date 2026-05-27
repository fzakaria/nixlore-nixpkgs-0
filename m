From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python314Packages.opentelemetry-semantic-conventions-ai: update meta.homepage
Date: Wed, 27 May 2026 15:18:05 +0000
Message-ID: <524890.patch.057bd4a56cea@nixpkgs.nixlore.dev>
In-Reply-To: <524890@nixpkgs.nixlore.dev>
References: <524890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524890/commits/057bd4a56cea3d910100441ab47ade8135efaf56
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../opentelemetry-semantic-conventions-ai/default.nix           | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/opentelemetry-semantic-conventions-ai/default.nix b/pkgs/development/python-modules/opentelemetry-semantic-conventions-ai/default.nix
index 623e6501660a..14c16f870d03 100644
--- a/pkgs/development/python-modules/opentelemetry-semantic-conventions-ai/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-semantic-conventions-ai/default.nix
@@ -31,7 +31,7 @@ buildPythonPackage {
 
   meta = {
     description = "Open-source observability for your GenAI or LLM application, based on OpenTelemetry";
-    homepage = "https://github.com/traceloop/openllmetry";
+    homepage = "https://github.com/traceloop/openllmetry/tree/main/packages/opentelemetry-semantic-conventions-ai";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ lach ];
   };
