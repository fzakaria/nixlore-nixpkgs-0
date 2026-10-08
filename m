From: "body20002" <body20002.test@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tron-terminal: enable structured attributes
Date: Thu, 08 Oct 2026 19:59:19 +0000
Message-ID: <571851.patch.4f26a85ac935@nixpkgs.nixlore.dev>
In-Reply-To: <571851@nixpkgs.nixlore.dev>
References: <571851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571851/commits/4f26a85ac93551917e3a38fa7484c8d823f6523a
X-GitHub-Login: body20002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enable structured attributes as required for new top-level packages by nixpkgs-vet (NPV-166).

Assisted-by: OpenCode (OpenAI GPT-6.1-Sol, openai/gpt-6.1-sol)
---
 pkgs/by-name/tr/tron-terminal/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/tr/tron-terminal/package.nix b/pkgs/by-name/tr/tron-terminal/package.nix
index e2c56c82b6f2..c14e94217f74 100644
--- a/pkgs/by-name/tr/tron-terminal/package.nix
+++ b/pkgs/by-name/tr/tron-terminal/package.nix
@@ -19,6 +19,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tron-terminal";
   version = "0.4.4";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "skyline69";
     repo = "tron-terminal";
