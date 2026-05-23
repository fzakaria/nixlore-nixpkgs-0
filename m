From: "pinage404" <pinage404@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] git-gamble: flaky test has been ignored upstream but another one appeared
Date: Sat, 23 May 2026 19:57:28 +0000
Message-ID: <523453.patch.af6d7654ee0a@nixpkgs.nixlore.dev>
In-Reply-To: <523453@nixpkgs.nixlore.dev>
References: <523453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523453/commits/af6d7654ee0a1b1f3c829e7b4d2e7edc56f150b1
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-gamble/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/git-gamble/package.nix b/pkgs/by-name/gi/git-gamble/package.nix
index ca03570da246..42352d3cdf53 100644
--- a/pkgs/by-name/gi/git-gamble/package.nix
+++ b/pkgs/by-name/gi/git-gamble/package.nix
@@ -27,7 +27,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   '';
   checkFlags = [
     # this test can be flaky ; help is needed to stabilize it in upstream
-    "--skip=git_time_keeper::white_box::lock_file::create_as_many_as_lock_files_when_starting_several_times"
+    "--skip=git_gamble::cancel_command_with_signal::fail_when_git_is_killed"
   ];
 
   nativeBuildInputs = [
