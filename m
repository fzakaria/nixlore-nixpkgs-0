From: "Else, Someone" <else@someonex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] maintainers/teams: cuda -> cuda{A,B}
Date: Wed, 04 Nov 2026 23:18:44 +0000
Message-ID: <583373.patch.6bf025564143@nixpkgs.nixlore.dev>
In-Reply-To: <583373@nixpkgs.nixlore.dev>
References: <583373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583373/commits/6bf025564143db02af2190a72c78af00c5b67ef5
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 36 ++++++++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 0551ad56bf02..5bf6c7c24230 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -184,6 +184,8 @@ with lib.maintainers;
     members = [
       SomeoneSerge
       connorbaker
+      GaetanLepage
+      YorikSar
       # samuela?
       # Kevin?
       # Fridh?
@@ -222,6 +224,40 @@ with lib.maintainers;
     '';
   };
 
+  # Starting late 2024
+  cudaA = {
+    shortName = "cudaA";
+    members = [
+      SomeoneSerge
+      connorbaker
+      GaetanLepage # Starting Autumn 2025
+    ];
+    scope = ''
+      Supporting GPU-Accelerated Scientific Computing.
+      Towards self-employed maintainership.
+
+      Make it possible for self-employed maintainers derive or combine with running profitable SMEs from Nixpkgs maintainership.
+      Force Nixpkgs CUDA and Nixpkgs to behave as "ruthless capitalist" entities
+      when negotiating with Big Tech, Finance, "AI", or Military consumers.
+      Reduce maintainers' perverse incentives and COIs
+      rooted in their material conditions: employment, sedentism, non-ownership and lack of assets,
+      inability to afford to lose a source of income, inability to cross borders.
+    '';
+  };
+
+  cudaB = {
+    shortName = "cudaB";
+    members = [
+      YorikSar # Starting Autumn 2025
+      # MODUS
+    ];
+    scope = ''
+      Package CUDA-enabled packages.
+
+      Make it possible for non-owner employees to participate in maintainership and governance.
+    '';
+  };
+
   darwin = {
     github = "darwin-core";
     enableFeatureFreezePing = true;
