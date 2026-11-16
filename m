From: "JEFF7712" <rupanpandyan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] hass-bridge: enable strict dependencies and structured attributes
Date: Mon, 16 Nov 2026 20:08:49 +0000
Message-ID: <589154.patch.355bf6fe0d4a@nixpkgs.nixlore.dev>
In-Reply-To: <589154@nixpkgs.nixlore.dev>
References: <589154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589154/commits/355bf6fe0d4a7e92afeec9954be7b39e55ab1971
X-GitHub-Login: JEFF7712
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/ha/hass-bridge/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ha/hass-bridge/package.nix b/pkgs/by-name/ha/hass-bridge/package.nix
index fdeebdb034c7..14b783b93ad2 100644
--- a/pkgs/by-name/ha/hass-bridge/package.nix
+++ b/pkgs/by-name/ha/hass-bridge/package.nix
@@ -14,6 +14,8 @@ in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "hass-bridge";
   version = "0.5.0";
+  __structuredAttrs = true;
+  strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "konradk";
