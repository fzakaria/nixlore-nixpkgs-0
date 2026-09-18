From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nuclei: add __structuredAttrs
Date: Fri, 18 Sep 2026 10:05:28 +0000
Message-ID: <564536.patch.98700d7a9cfa@nixpkgs.nixlore.dev>
In-Reply-To: <564536@nixpkgs.nixlore.dev>
References: <564536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564536/commits/98700d7a9cfa6c6e4cd20a65cebb828338359c35
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3c45a4e2de19edc24443dea7781ad951e26e68ef)
---
 pkgs/by-name/nu/nuclei/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/nu/nuclei/package.nix b/pkgs/by-name/nu/nuclei/package.nix
index b1cd5b4b0169..e5592ed7020d 100644
--- a/pkgs/by-name/nu/nuclei/package.nix
+++ b/pkgs/by-name/nu/nuclei/package.nix
@@ -9,6 +9,8 @@ buildGoModule (finalAttrs: {
   pname = "nuclei";
   version = "3.11.1";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "projectdiscovery";
     repo = "nuclei";
