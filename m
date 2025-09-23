From: "Lucy" <git@lucy.giving>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.checkov: add meta.mainProgram
Date: Tue, 23 Sep 2025 13:03:47 +0000
Message-ID: <445536.patch.5a16707d3be0@nixpkgs.nixlore.dev>
In-Reply-To: <445536@nixpkgs.nixlore.dev>
References: <445536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445536/commits/5a16707d3be015932eea5baf04c0b1438d11d4ca
X-GitHub-Login: lesbiannix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/checkov/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ch/checkov/package.nix b/pkgs/by-name/ch/checkov/package.nix
index a68926cbab21..0e0683eda207 100644
--- a/pkgs/by-name/ch/checkov/package.nix
+++ b/pkgs/by-name/ch/checkov/package.nix
@@ -199,6 +199,7 @@ python3.pkgs.buildPythonApplication rec {
       Prevent cloud misconfigurations during build-time for Terraform, Cloudformation,
       Kubernetes, Serverless framework and other infrastructure-as-code-languages.
     '';
+    mainProgram = "checkov";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       anhdle14
