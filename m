From: "samfundev" <samdinner@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefox-devedition: build in cuda release
Date: Fri, 19 Sep 2025 18:58:57 +0000
Message-ID: <444417.patch.0d708b7b449d@nixpkgs.nixlore.dev>
In-Reply-To: <444417@nixpkgs.nixlore.dev>
References: <444417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444417/commits/0d708b7b449d2bd25b4df20d210399314d2e46ba
X-GitHub-Login: samfundev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-cuda.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/release-cuda.nix b/pkgs/top-level/release-cuda.nix
index 5dfc7ce01212..a008444caa58 100644
--- a/pkgs/top-level/release-cuda.nix
+++ b/pkgs/top-level/release-cuda.nix
@@ -90,6 +90,8 @@ let
       firefox-unwrapped = linux;
       firefox-beta = linux;
       firefox-beta-unwrapped = linux;
+      firefox-devedition = linux;
+      firefox-devedition-unwrapped = linux;
       gimp = linux;
       gimp3 = linux;
       gpu-screen-recorder = linux;
