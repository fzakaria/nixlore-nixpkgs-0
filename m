From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/gocron: use systemd container
Date: Mon, 07 Sep 2026 20:22:19 +0000
Message-ID: <561014.patch.10d80888da2a@nixpkgs.nixlore.dev>
In-Reply-To: <561014@nixpkgs.nixlore.dev>
References: <561014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561014/commits/10d80888da2a4aa3884a63523eec665f93f60b6e
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/gocron.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/gocron.nix b/nixos/tests/gocron.nix
index 705cfb84ec6f..76703f961e1c 100644
--- a/nixos/tests/gocron.nix
+++ b/nixos/tests/gocron.nix
@@ -4,7 +4,7 @@
   name = "gocron";
   meta.maintainers = with pkgs.lib.maintainers; [ juliusfreudenberger ];
 
-  nodes.machine = {
+  containers.machine = {
     services.gocron = {
       enable = true;
       settings = {
