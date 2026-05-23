From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atlauncher: fix aarch64-linux build
Date: Sat, 23 May 2026 04:51:03 +0000
Message-ID: <523233.rc3292100399@nixpkgs.nixlore.dev>
In-Reply-To: <523233.patch.9c081c4653f7@nixpkgs.nixlore.dev>
References: <523233@nixpkgs.nixlore.dev> <523233.patch.9c081c4653f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523233#discussion_r3292100399
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atlauncher/package.nix b/pkgs/by-name/at/atlauncher/package.nix
> @@ -52,8 +58,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>  
>    gradleFlags = [
>      "-Dorg.gradle.java.home=${jdk17_headless.home}"
> -    "--exclude-task"
> -    "createExe"

If the `createExe` task is included, does the ATLauncher executable also exist without us doing the wrapping in the install phase?
