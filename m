From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] macvim: mark vulnerable
Date: Sun, 12 Oct 2025 16:10:27 +0000
Message-ID: <451385.patch.863220cafc7a@nixpkgs.nixlore.dev>
In-Reply-To: <451385@nixpkgs.nixlore.dev>
References: <451385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451385/commits/863220cafc7aac7752480b6ddc3410a619439aae
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/macvim.nix | 26 ++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/pkgs/applications/editors/vim/macvim.nix b/pkgs/applications/editors/vim/macvim.nix
index 2bad4b51401f..51dd36f47e96 100644
--- a/pkgs/applications/editors/vim/macvim.nix
+++ b/pkgs/applications/editors/vim/macvim.nix
@@ -217,5 +217,31 @@ stdenv.mkDerivation (finalAttrs: {
     hydraPlatforms = [ ]; # hydra can't build this as long as we rely on Xcode and sandboxProfile
     # Needs updating to a newer MacVim for Python and Ruby version support
     broken = true;
+    knownVulnerabilities = [
+      "CVE-2023-46246"
+      "CVE-2023-48231"
+      "CVE-2023-48232"
+      "CVE-2023-48233"
+      "CVE-2023-48234"
+      "CVE-2023-48235"
+      "CVE-2023-48236"
+      "CVE-2023-48237"
+      "CVE-2023-48706"
+      "CVE-2023-5344"
+      "CVE-2023-5441"
+      "CVE-2023-5535"
+      "CVE-2024-22667"
+      "CVE-2024-41957"
+      "CVE-2024-41965"
+      "CVE-2024-43374"
+      "CVE-2024-47814"
+      "CVE-2025-1215"
+      "CVE-2025-22134"
+      "CVE-2025-24014"
+      "CVE-2025-26603"
+      "CVE-2025-29768"
+      "CVE-2025-53905"
+      "CVE-2025-53906"
+    ];
   };
 })
