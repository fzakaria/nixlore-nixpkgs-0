From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] verible: update deps hashes for bazel_7 7.7.2
Date: Fri, 31 Oct 2025 18:53:39 +0000
Message-ID: <457326.patch.568fd3017fa9@nixpkgs.nixlore.dev>
In-Reply-To: <457326@nixpkgs.nixlore.dev>
References: <457326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457326/commits/568fd3017fa9ad97907ef08f2088a0ca00f6b066
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ve/verible/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ve/verible/package.nix b/pkgs/by-name/ve/verible/package.nix
index b6c40317dcfe..560a349d7709 100644
--- a/pkgs/by-name/ve/verible/package.nix
+++ b/pkgs/by-name/ve/verible/package.nix
@@ -65,9 +65,9 @@ buildBazelPackage {
     '';
     hash =
       {
-        aarch64-linux = "sha256-1jEiJJycHZ2LybV13AUCXjUbUTY1ZhH09aG9oVzOEto=";
-        x86_64-linux = "sha256-RXji3oV9ccUfje8+i73w7dox9e4wZH3KADJ+YecFgL4=";
-        aarch64-darwin = "sha256-mQM82RlRIyLRZeo5vQh+Bm7W+1eCmwj9yEYRe9blJFg=";
+        aarch64-linux = "sha256-BzlpIgekwv4KXCVv8E+Qn2qWxz0PliJEq+ZU7++IehU=";
+        x86_64-linux = "sha256-uaBpGgEQ3EpUCjxaCTVcF4pCJHH8IwpHBrNa5emS3tM=";
+        aarch64-darwin = "sha256-5Yn1LJbqPNS+79ewbJ0ExTBarqcMwzzyCzTwXriYwyA=";
       }
       .${system} or (throw "No hash for system: ${system}");
   };
