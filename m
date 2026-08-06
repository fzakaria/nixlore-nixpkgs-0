From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hayabusa-sec: 3.7.0-unstable-2025-12-02 -> 4.0.0
Date: Thu, 06 Aug 2026 14:15:06 +0000
Message-ID: <549889.rc3729535712@nixpkgs.nixlore.dev>
In-Reply-To: <549889.patch.29664ad739af@nixpkgs.nixlore.dev>
References: <549889@nixpkgs.nixlore.dev> <549889.patch.29664ad739af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549889#discussion_r3729535712
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hayabusa-sec/package.nix b/pkgs/by-name/ha/hayabusa-sec/package.nix
> @@ -3,26 +3,25 @@
> [...]
>    rust-jemalloc-sys,
>  }:
>  
> -rustPlatform.buildRustPackage {
> +rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "hayabusa-sec";
> -  version = "3.7.0-unstable-2025-12-02";
> +  version = "4.0.0";

The PR description template is still unfilled (no summary and no linked changelog). For a major update like 4.0.0, please add a short summary and link to the upstream release notes/changelog so reviewers can assess breaking changes.
