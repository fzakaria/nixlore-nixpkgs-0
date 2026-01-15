From: "Zexin Yuan" <git@yzx9.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.litellm: update description
Date: Thu, 15 Jan 2026 13:01:40 +0000
Message-ID: <480365.patch.0b9d07c5b2db@nixpkgs.nixlore.dev>
In-Reply-To: <480365@nixpkgs.nixlore.dev>
References: <480365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480365/commits/0b9d07c5b2db18103330ec3505c32bc0a90e2544
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/litellm/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/litellm/default.nix b/pkgs/development/python-modules/litellm/default.nix
index bbfb5819def8..c0ffb01e3853 100644
--- a/pkgs/development/python-modules/litellm/default.nix
+++ b/pkgs/development/python-modules/litellm/default.nix
@@ -146,7 +146,13 @@ buildPythonPackage rec {
   };
 
   meta = {
-    description = "Use any LLM as a drop in replacement for gpt-3.5-turbo. Use Azure, OpenAI, Cohere, Anthropic, Ollama, VLLM, Sagemaker, HuggingFace, Replicate (100+ LLMs)";
+    description = "Call 100+ LLMs in OpenAI format";
+    longDescription = ''
+      Python SDK, Proxy Server (AI Gateway) to call 100+ LLM APIs in
+      OpenAI (or native) format, with cost tracking, guardrails,
+      loadbalancing and logging. [Bedrock, Azure, OpenAI, VertexAI,
+      Cohere, Anthropic, Sagemaker, HuggingFace, VLLM, NVIDIA NIM]
+    '';
     mainProgram = "litellm";
     homepage = "https://github.com/BerriAI/litellm";
     changelog = "https://github.com/BerriAI/litellm/releases/tag/${src.tag}";
