From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.lerobot: set __darwinAllowLocalNetworking
Date: Sat, 20 Jun 2026 19:59:21 +0000
Message-ID: <533703.patch.7607c6b46448@nixpkgs.nixlore.dev>
In-Reply-To: <533703@nixpkgs.nixlore.dev>
References: <533703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533703/commits/7607c6b464484985a73d98b70c124201b24bb11e
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Gaétan Lepage <gaetan@glepage.com>
---
 pkgs/development/python-modules/lerobot/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/lerobot/default.nix b/pkgs/development/python-modules/lerobot/default.nix
index b90b17e79c14..0f17e4aae69d 100644
--- a/pkgs/development/python-modules/lerobot/default.nix
+++ b/pkgs/development/python-modules/lerobot/default.nix
@@ -198,6 +198,8 @@ buildPythonPackage (finalAttrs: {
     "tests/policies/rtc/test_modeling_rtc.py"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Making AI for Robotics more accessible with end-to-end learning";
     homepage = "https://github.com/huggingface/lerobot";
