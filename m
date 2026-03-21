From: "savtrip" <savtrip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugo: 0.155.3 -> 0.158.0
Date: Sat, 21 Mar 2026 13:30:27 +0000
Message-ID: <501531.rc2969590723@nixpkgs.nixlore.dev>
In-Reply-To: <501531.rc2969585359@nixpkgs.nixlore.dev>
References: <501531@nixpkgs.nixlore.dev> <501531.rc2969585359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501531#discussion_r2969590723
X-GitHub-Login: savtrip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hu/hugo/package.nix b/pkgs/by-name/hu/hugo/package.nix
> @@ -11,22 +11,23 @@
> [...]
> +  vendorHash = "sha256-StGdZ1FP6906jFbqoYQgrbEOx1YPCsqE+01ITQgtaEU=";
>  
>    checkFlags =
>      let
>        skippedTestPrefixes = [
>          # Workaround for "failed to load modules"
>          "TestCommands/mod"
> +        "TestCommands/hugo__static_issue14507"

From what I see there are 3 test cases in hugo that require git to perform tests and both have been ignored.

https://github.com/user-attachments/assets/87f1f2ff-3bb8-487f-918f-cc77869f6d10
