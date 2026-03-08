From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multiviewer-for-f1: 2.1.0 -> 2.6.0
Date: Sun, 08 Mar 2026 00:23:50 +0000
Message-ID: <497742.rc2900872344@nixpkgs.nixlore.dev>
In-Reply-To: <497742.patch.0a381a939eee@nixpkgs.nixlore.dev>
References: <497742@nixpkgs.nixlore.dev> <497742.patch.0a381a939eee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497742#discussion_r2900872344
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/multiviewer-for-f1/package.nix b/pkgs/by-name/mu/multiviewer-for-f1/package.nix
> @@ -31,15 +31,15 @@
> [...]
>  let
> -  id = "305607196";
> +  id = "367699519";
>  in
>  stdenvNoCC.mkDerivation (finalAttrs: {
>    pname = "multiviewer-for-f1";
> -  version = "2.3.0";
> +  version = "2.6.0";

PR metadata/title says this is an update from 2.1.0 -> 2.6.0, but the derivation currently updates from 2.3.0 -> 2.6.0 (based on the previous version in this file). Please align the PR title/description with the actual starting version, or explain if another change updated it to 2.3.0 already.
