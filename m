From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fable: 5.15.0 -> 5.17.0
Date: Wed, 09 Sep 2026 19:12:17 +0000
Message-ID: <561701.patch.5b91deea23f6@nixpkgs.nixlore.dev>
In-Reply-To: <561701@nixpkgs.nixlore.dev>
References: <561701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561701/commits/5b91deea23f61d72f08314e812186a3ba5424767
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fable/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/fable/package.nix b/pkgs/by-name/fa/fable/package.nix
index bc779eb3430a..3235e797ed71 100644
--- a/pkgs/by-name/fa/fable/package.nix
+++ b/pkgs/by-name/fa/fable/package.nix
@@ -7,9 +7,9 @@
 
 buildDotnetGlobalTool (finalAttrs: {
   pname = "fable";
-  version = "5.15.0";
+  version = "5.17.0";
 
-  nugetHash = "sha256-HnUVyhoT+MhSzuNGVkQTHB4DqTvtpMRWc6tiPVxarxE=";
+  nugetHash = "sha256-4PQsqgQmgLmKCNCoI6I/mLqviHQG5Ob1QWlR35jRx1o=";
 
   dotnet-sdk = dotnetCorePackages.sdk_10_0;
   dotnet-runtime = dotnetCorePackages.runtime_10_0;
