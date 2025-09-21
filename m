From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] searxng: relax whitenoise
Date: Sun, 21 Sep 2025 13:31:05 +0000
Message-ID: <444966.patch.c4e71ec2b0cb@nixpkgs.nixlore.dev>
In-Reply-To: <444966@nixpkgs.nixlore.dev>
References: <444966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444966/commits/c4e71ec2b0cb6e8d2ec78199c25b73b3d344eaaf
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/searxng/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/se/searxng/package.nix b/pkgs/by-name/se/searxng/package.nix
index a4c214de36df..06be3a17c5f3 100644
--- a/pkgs/by-name/se/searxng/package.nix
+++ b/pkgs/by-name/se/searxng/package.nix
@@ -32,6 +32,7 @@ python.pkgs.toPythonModule (
       "httpx-socks"
       "lxml"
       "typer-slim"
+      "whitenoise"
     ];
 
     preBuild =
