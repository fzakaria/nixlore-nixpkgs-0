From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gst_all_1.gstreamermm: enable strictDeps & structuredAttrs
Date: Mon, 16 Nov 2026 02:11:40 +0000
Message-ID: <588851.patch.5fa3baaa1fde@nixpkgs.nixlore.dev>
In-Reply-To: <588851@nixpkgs.nixlore.dev>
References: <588851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588851/commits/5fa3baaa1fde53c185bdf6c7b115a162d6c7ecfd
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gstreamer/gstreamermm/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/gstreamer/gstreamermm/default.nix b/pkgs/development/libraries/gstreamer/gstreamermm/default.nix
index 48b55121be36..83bbd8541980 100644
--- a/pkgs/development/libraries/gstreamer/gstreamermm/default.nix
+++ b/pkgs/development/libraries/gstreamer/gstreamermm/default.nix
@@ -33,6 +33,9 @@ stdenv.mkDerivation rec {
     "dev"
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
     apple-sdk_gstreamer
   ];
