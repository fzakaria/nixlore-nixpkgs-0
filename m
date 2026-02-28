From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdr10plus_tool: 1.7.1 -> 1.7.2
Date: Sat, 28 Feb 2026 15:01:32 +0000
Message-ID: <495227.rc2867546610@nixpkgs.nixlore.dev>
In-Reply-To: <495227.patch.9a50ac9b9db3@nixpkgs.nixlore.dev>
References: <495227@nixpkgs.nixlore.dev> <495227.patch.9a50ac9b9db3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495227#discussion_r2867546610
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hd/hdr10plus_tool/package.nix b/pkgs/by-name/hd/hdr10plus_tool/package.nix
> @@ -14,16 +14,16 @@
>  
>  rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "hdr10plus_tool";
> -  version = "1.7.1";
> +  version = "1.7.2";

The PR description still contains the default template text and doesn’t link to the upstream changelog / release notes for the 1.7.1 → 1.7.2 update. Please add a brief summary and a link (e.g., the GitHub release/tag URL) so reviewers can quickly assess potential breaking changes.
