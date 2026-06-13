From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] installShellFiles: correct comment for installShellCompletion signature
Date: Sat, 13 Jun 2026 14:27:47 +0000
Message-ID: <531382.patch.da4fd48cc475@nixpkgs.nixlore.dev>
In-Reply-To: <531382@nixpkgs.nixlore.dev>
References: <531382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531382/commits/da4fd48cc475a95ffb9fc9ad14b637862b81f73b
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/installShellFiles/setup-hook.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/in/installShellFiles/setup-hook.sh b/pkgs/by-name/in/installShellFiles/setup-hook.sh
index 7835e320b6cb..92c50204077b 100644
--- a/pkgs/by-name/in/installShellFiles/setup-hook.sh
+++ b/pkgs/by-name/in/installShellFiles/setup-hook.sh
@@ -100,7 +100,7 @@ installManPage() {
     done
 }
 
-# installShellCompletion [--cmd <name>] ([--bash|--fish|--zsh] [--name <name>] <path>)...
+# installShellCompletion [--cmd <name>] ([--bash|--fish|--zsh|--nushell] [--name <name>] <path>)...
 #
 # Each path is installed into the appropriate directory for shell completions for the given shell.
 # If one of `--bash`, `--fish`, `--zsh`, or `--nushell` is given the path is assumed to belong to
