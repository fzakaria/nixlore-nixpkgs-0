From: "Mio" <mio@mio19.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shell-gpt: fix build issue
Date: Fri, 14 Nov 2025 00:41:08 +0000
Message-ID: <461412.patch.aeedac8f7cfe@nixpkgs.nixlore.dev>
In-Reply-To: <461412@nixpkgs.nixlore.dev>
References: <461412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461412/commits/aeedac8f7cfe36b62f06826f223eac9773080d80
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shell-gpt/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sh/shell-gpt/package.nix b/pkgs/by-name/sh/shell-gpt/package.nix
index a008b0955810..96d8144e83a2 100644
--- a/pkgs/by-name/sh/shell-gpt/package.nix
+++ b/pkgs/by-name/sh/shell-gpt/package.nix
@@ -23,6 +23,7 @@ python3.pkgs.buildPythonApplication rec {
     "typer"
     "instructor"
     "jinja2"
+    "openai"
   ];
 
   build-system = with python3.pkgs; [ hatchling ];
