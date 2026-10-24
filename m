From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] baddns: enable support for darwin
Date: Sat, 24 Oct 2026 22:50:31 +0000
Message-ID: <578555.patch.1483544b84ca@nixpkgs.nixlore.dev>
In-Reply-To: <578555@nixpkgs.nixlore.dev>
References: <578555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578555/commits/1483544b84cadf2d7cd02f15eb6efc436556884b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/baddns/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ba/baddns/package.nix b/pkgs/by-name/ba/baddns/package.nix
index 9cf6266ad228..acb44304acd8 100644
--- a/pkgs/by-name/ba/baddns/package.nix
+++ b/pkgs/by-name/ba/baddns/package.nix
@@ -77,6 +77,8 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     "test_txt_with_cname_findings"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Tool to check subdomains for subdomain takeovers and other DNS issues";
     homepage = "https://github.com/blacklanternsecurity/baddns/";
