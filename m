From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] migrate-to-uv: 0.11.1 -> 0.12.0
Date: Thu, 16 Apr 2026 06:53:38 +0000
Message-ID: <510496.rc3091281963@nixpkgs.nixlore.dev>
In-Reply-To: <510496.patch.4d5beb48978f@nixpkgs.nixlore.dev>
References: <510496@nixpkgs.nixlore.dev> <510496.patch.4d5beb48978f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510496#discussion_r3091281963
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/migrate-to-uv/package.nix b/pkgs/by-name/mi/migrate-to-uv/package.nix
> @@ -11,19 +11,19 @@
>  
>  python3.pkgs.buildPythonApplication (finalAttrs: {
>    pname = "migrate-to-uv";
> -  version = "0.11.1";
> +  version = "0.12.0";

The PR title/description indicates this is only an upstream owner change, but this diff also bumps `version` to 0.12.0 (and updates hashes). If this is intentional, please update the PR description accordingly; if not, keep the version at the previous value to avoid an unintended package update.
