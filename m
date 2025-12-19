From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-cve-search: update hashes
Date: Fri, 19 Dec 2025 04:10:25 +0000
Message-ID: <472267.patch.4e2c492945fd@nixpkgs.nixlore.dev>
In-Reply-To: <472267@nixpkgs.nixlore.dev>
References: <472267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472267/commits/4e2c492945fd0c8e7bbd40c05c7c96f8f3c775f0
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-cve-search/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/go-cve-search/package.nix b/pkgs/by-name/go/go-cve-search/package.nix
index 483c8a7414e7..8d647a459cf3 100644
--- a/pkgs/by-name/go/go-cve-search/package.nix
+++ b/pkgs/by-name/go/go-cve-search/package.nix
@@ -12,7 +12,7 @@ buildGoModule rec {
     owner = "s-index";
     repo = "go-cve-search";
     tag = "v${version}";
-    hash = "sha256-ofa6lfA3XKj70YM6AVNKRgGI53teK7OB09luAom8HpQ=";
+    hash = "sha256-gx2No5XGflGY6TIU92gz9XrNDzd4NiSuxpbwxChlqWo=";
   };
 
   vendorHash = "sha256-QXYjLPrfIPcZE8UTcE1kR9QQIusR/rAJG+e/IQ4P0PU=";
