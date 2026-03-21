From: "savtrip" <savtrip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugo: 0.155.3 -> 0.158.0
Date: Sat, 21 Mar 2026 13:52:39 +0000
Message-ID: <501531.rc2969612882@nixpkgs.nixlore.dev>
In-Reply-To: <501531.rc2969585359@nixpkgs.nixlore.dev>
References: <501531@nixpkgs.nixlore.dev> <501531.rc2969585359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501531#discussion_r2969612882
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

After investigation the ignores were first added in this commit: https://github.com/NixOS/nixpkgs/pull/368072/changes/50533883d88fd8ac9ef00592f2f3ad4ff5a4503e
