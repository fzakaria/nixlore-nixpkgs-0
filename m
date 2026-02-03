From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beam*Packages.{lfe,pc,rebar3-nix,rebar3-proper}: set pname
Date: Tue, 03 Feb 2026 16:09:43 +0000
Message-ID: <486595.patch.fa5426173974@nixpkgs.nixlore.dev>
In-Reply-To: <486595@nixpkgs.nixlore.dev>
References: <486595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486595/commits/fa54261739748387a992282431c600d825cdae39
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/beam-modules/build-rebar3.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/beam-modules/build-rebar3.nix b/pkgs/development/beam-modules/build-rebar3.nix
index f59856953af4..a4c9ca4eb8df 100644
--- a/pkgs/development/beam-modules/build-rebar3.nix
+++ b/pkgs/development/beam-modules/build-rebar3.nix
@@ -56,6 +56,7 @@ let
       attrs
       // {
 
+        pname = name;
         name = "${name}-${version}";
         inherit version;
 
