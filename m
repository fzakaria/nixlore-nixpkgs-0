From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kiro: init at 0.2.13
Date: Tue, 05 Aug 2025 17:29:01 +0000
Message-ID: <425607.c3156003479@nixpkgs.nixlore.dev>
In-Reply-To: <425607@nixpkgs.nixlore.dev>
References: <425607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425607#issuecomment-3156003479
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works standalone, but I wasn't able to test it with nixpkgs-update (I think because kiro doesn't exist in master, but not certain).

[update.sh.txt](https://github.com/user-attachments/files/21604406/update.sh.txt)

```diff
--- a/pkgs/by-name/ki/kiro/package.nix
+++ b/pkgs/by-name/ki/kiro/package.nix
@@ -49,7 +49,7 @@ in
   patchVSCodePath = true;

   tests = { };
-  updateScript = null;
+  updateScript = ./update.sh;

   meta = {
     description = "IDE for Agentic AI workflows based on VS Code";
```
