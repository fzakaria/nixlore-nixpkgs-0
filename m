From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] checkstyle: drop `nexus-codehaus-snapshot` plugin repository
Date: Sun, 16 Aug 2026 16:44:45 +0000
Message-ID: <553342.rc3792255570@nixpkgs.nixlore.dev>
In-Reply-To: <553342@nixpkgs.nixlore.dev>
References: <553342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553342#discussion_r3792255570
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/checkstyle/package.nix b/pkgs/by-name/ch/checkstyle/package.nix
> @@ -20,6 +21,15 @@ maven.buildMavenPackage (finalAttrs: {
>  
>    mvnHash = "sha256-NWTabR7E3aXkLaERZmolOoWPzERnOT/1q7+DW815p9U=";
>  
> +  patches = [
> +    (fetchpatch2 {
> +      # PR: https://github.com/checkstyle/checkstyle/pull/21242

Since the PR is not merged yet, we must vendor the patch
