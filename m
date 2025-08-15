From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] carapace: 1.3.3 -> 1.4.1
Date: Fri, 15 Aug 2025 07:19:06 +0000
Message-ID: <433904.rc2278443452@nixpkgs.nixlore.dev>
In-Reply-To: <433904.r3123139425@nixpkgs.nixlore.dev>
References: <433904@nixpkgs.nixlore.dev> <433904.r3123139425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433904#discussion_r2278443452
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nushell/default.nix b/pkgs/shells/nushell/default.nix
> @@ -23,7 +23,7 @@ let
>    # NOTE: when updating this to a new non-patch version, please also try to
>    # update the plugins. Plugins only work if they are compiled for the same
>    # major/minor version.
> -  version = "0.104.0";
> +  version = "0.106.1";

The version update from 0.104.0 to 0.106.1 skips version 0.105.1 mentioned in the PR title. This inconsistency could indicate an error in either the title or the actual version being updated.
```suggestion
  version = "0.105.1";
```
