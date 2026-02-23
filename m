From: "codgician" <15964984+codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] open-webui: remove redundant dependencies to fix build failure
Date: Mon, 23 Feb 2026 10:06:00 +0000
Message-ID: <493262.patch.736d3e7d374d@nixpkgs.nixlore.dev>
In-Reply-To: <493262@nixpkgs.nixlore.dev>
References: <493262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493262/commits/736d3e7d374de7bec3bf0bab2a531f19fec6c476
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3e852a247f7c378bb112e0cd8b4ff82512c2de89)
---
 pkgs/by-name/op/open-webui/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/op/open-webui/package.nix b/pkgs/by-name/op/open-webui/package.nix
index c263c0f70131..5b5d790a5a1e 100644
--- a/pkgs/by-name/op/open-webui/package.nix
+++ b/pkgs/by-name/op/open-webui/package.nix
@@ -112,7 +112,6 @@ python3Packages.buildPythonApplication rec {
       ddgs
       docx2txt
       einops
-      extract-msg
       fake-useragent
       fastapi
       faster-whisper
@@ -126,7 +125,6 @@ python3Packages.buildPythonApplication rec {
       google-generativeai
       googleapis-common-protos
       httpx
-      iso-639
       itsdangerous
       langchain
       langchain-classic
@@ -156,7 +154,6 @@ python3Packages.buildPythonApplication rec {
       opentelemetry-instrumentation-httpx
       opentelemetry-instrumentation-aiohttp-client
       pandas
-      passlib
       peewee
       peewee-migrate
       pgvector
