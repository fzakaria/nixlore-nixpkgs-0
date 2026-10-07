From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] gnuradio: drop click-plugins from gr-modtool
Date: Wed, 07 Oct 2026 13:45:23 +0000
Message-ID: <571327.patch.f606b20355c2@nixpkgs.nixlore.dev>
In-Reply-To: <571327@nixpkgs.nixlore.dev>
References: <571327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571327/commits/f606b20355c21712785489d95f23627ebb03ae73
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream removed it in 3.10.11.0:

https://github.com/gnuradio/gnuradio/commit/ed33469d0f91c5d29224c2f64865f33889aaf00c
---
 pkgs/applications/radio/gnuradio/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/radio/gnuradio/default.nix b/pkgs/applications/radio/gnuradio/default.nix
index 270d463ae273..053c234deb66 100644
--- a/pkgs/applications/radio/gnuradio/default.nix
+++ b/pkgs/applications/radio/gnuradio/default.nix
@@ -223,7 +223,6 @@ let
     gr-modtool = {
       pythonRuntime = with python.pkgs; [
         click
-        click-plugins
         pygccxml
       ];
       cmakeEnableFlag = "GR_MODTOOL";
