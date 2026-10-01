From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefox-esr: also cache with rocmSupport = true
Date: Thu, 01 Oct 2026 18:22:35 +0000
Message-ID: <569115.patch.f3d2b04fbafb@nixpkgs.nixlore.dev>
In-Reply-To: <569115@nixpkgs.nixlore.dev>
References: <569115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569115/commits/f3d2b04fbafb2ab0eb0ce85c43977bff8300d0ef
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-cuda.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/release-cuda.nix b/pkgs/top-level/release-cuda.nix
index 8e8561b85a57..2c5b5995539a 100644
--- a/pkgs/top-level/release-cuda.nix
+++ b/pkgs/top-level/release-cuda.nix
@@ -92,6 +92,8 @@ let
       firefox-beta-unwrapped = linux;
       firefox-devedition = linux;
       firefox-devedition-unwrapped = linux;
+      firefox-esr = linux;
+      firefox-esr-unwrapped = linux;
       freecad = linux;
       gimp = linux;
       gpu-screen-recorder = linux;
