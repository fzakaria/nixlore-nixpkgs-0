From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nb-cli: add missing dependency
Date: Mon, 22 Dec 2025 15:22:29 +0000
Message-ID: <473322.patch.18e7ab4e05f4@nixpkgs.nixlore.dev>
In-Reply-To: <473322@nixpkgs.nixlore.dev>
References: <473322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473322/commits/18e7ab4e05f420347c89b02055226b7a36eca496
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nb/nb-cli/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/nb/nb-cli/package.nix b/pkgs/by-name/nb/nb-cli/package.nix
index 7d7e55121c0b..9dd519015158 100644
--- a/pkgs/by-name/nb/nb-cli/package.nix
+++ b/pkgs/by-name/nb/nb-cli/package.nix
@@ -37,6 +37,7 @@ python3.pkgs.buildPythonApplication rec {
     jinja2
     noneprompt
     nonestorage
+    packaging
     pydantic
     pyfiglet
     textual
