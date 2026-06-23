From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] erlang: add meta.mainProgram
Date: Tue, 23 Jun 2026 16:48:22 +0000
Message-ID: <534651.patch.ef53a9d8ad55@nixpkgs.nixlore.dev>
In-Reply-To: <534651@nixpkgs.nixlore.dev>
References: <534651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534651/commits/ef53a9d8ad55092e965e8d84e1d90b849ca1f149
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/erlang/generic-builder.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/interpreters/erlang/generic-builder.nix b/pkgs/development/interpreters/erlang/generic-builder.nix
index 646bf961f038..1de407287b7d 100644
--- a/pkgs/development/interpreters/erlang/generic-builder.nix
+++ b/pkgs/development/interpreters/erlang/generic-builder.nix
@@ -161,6 +161,7 @@ stdenv.mkDerivation {
   };
 
   meta = {
+    mainProgram = "erl";
     homepage = "https://www.erlang.org/";
     downloadPage = "https://www.erlang.org/download.html";
     description = "Programming language used for massively scalable soft real-time systems";
