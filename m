From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jenkins: 2.580.1 -> 2.580.2
Date: Wed, 28 Oct 2026 22:11:06 +0000
Message-ID: <580252.patch.f9d7687569c1@nixpkgs.nixlore.dev>
In-Reply-To: <580252@nixpkgs.nixlore.dev>
References: <580252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580252/commits/f9d7687569c1e69cb27b309ab9f2cab523549e11
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.jenkins.io/changelog-stable/#v2.580.2

Fixes 15 CVEs:

- CVE-2026-117612
- CVE-2026-117613
- CVE-2026-117614
- CVE-2026-117615
- CVE-2026-117616
- CVE-2026-117617
- CVE-2026-117621
- CVE-2026-117622
- CVE-2026-117623
- CVE-2026-117618
- CVE-2026-117619
- CVE-2026-117620
- CVE-2026-117624
- CVE-2026-117625
- CVE-2026-117626

Signed-off-by: Felix Singer <felixsinger@posteo.net>
(cherry picked from commit 37209ebf4020c1cb63e6ad306f2eda5a5ef8f120)
---
 pkgs/by-name/je/jenkins/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/je/jenkins/package.nix b/pkgs/by-name/je/jenkins/package.nix
index f1001cfcc054..99455b632c09 100644
--- a/pkgs/by-name/je/jenkins/package.nix
+++ b/pkgs/by-name/je/jenkins/package.nix
@@ -18,11 +18,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "jenkins";
-  version = "2.580.1";
+  version = "2.580.2";
 
   src = fetchurl {
     url = "https://get.jenkins.io/war-stable/${finalAttrs.version}/jenkins.war";
-    hash = "sha256-OTvyR2NS3XJlGf0fks5m6sfSPAk25pZ0ILcXBgxMQNA=";
+    hash = "sha256-2YAy0kAcVAo1YTqC7TWJIfzzFm1ebqqvYKeUGEW+MlE=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
