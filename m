From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/OWNERS: assign @uninsane to mpvScripts scope
Date: Sun, 14 Dec 2025 08:34:35 +0000
Message-ID: <470655.patch.f3beabfe9aa1@nixpkgs.nixlore.dev>
In-Reply-To: <470655@nixpkgs.nixlore.dev>
References: <470655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470655/commits/f3beabfe9aa16f4f736f0f9ead4065ee1f55fadd
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PRs which add packages to the mpvScripts scope today have a
difficult time finding qualified reviewers and often sit
idle/unnoticed for months. using the ci/OWNERS tooling here
ought to help more of those PRs to not fall through the cracks.
---
 ci/OWNERS | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/ci/OWNERS b/ci/OWNERS
index 19100d11b58e..16d6632babe6 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -372,6 +372,10 @@ pkgs/development/python-modules/buildcatrust/ @ajs124 @lukegb @mweinelt
 # LuaPackages
 /pkgs/development/lua-modules         @NixOS/lua
 
+# mpvScripts
+/pkgs/applications/video/mpv/scripts            @uninsane
+/pkgs/applications/video/mpv/scripts.nix        @uninsane
+
 # Neovim
 /pkgs/applications/editors/neovim      @NixOS/neovim
 
