From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] lib/sources: add Darcs to cleanSource
Date: Sat, 04 Oct 2025 14:58:28 +0000
Message-ID: <448555.patch.c2b0328fa1df@nixpkgs.nixlore.dev>
In-Reply-To: <448555@nixpkgs.nixlore.dev>
References: <448555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448555/commits/c2b0328fa1df175accbb90d49b486b4afe30305f
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/sources.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/lib/sources.nix b/lib/sources.nix
index 171eefd0df89..4d67ea30b62c 100644
--- a/lib/sources.nix
+++ b/lib/sources.nix
@@ -50,6 +50,7 @@ let
             || baseName == ".hg"
             || baseName == ".jj"
             || baseName == ".pijul"
+            || baseName == "_darcs"
           )
       )
       ||
