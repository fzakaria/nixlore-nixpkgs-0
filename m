From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] codex: add voice support
Date: Wed, 07 Oct 2026 07:29:52 +0000
Message-ID: <566925.rc4204220270@nixpkgs.nixlore.dev>
In-Reply-To: <566925.patch.90f0ad6eb21e@nixpkgs.nixlore.dev>
References: <566925@nixpkgs.nixlore.dev> <566925.patch.90f0ad6eb21e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566925#discussion_r4204220270
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
> @@ -5,42 +5,97 @@
> [...]
>    pname = "codex";
>    version = "0.160.1";
>  
>    src = fetchFromGitHub {
>      owner = "openai";
>      repo = "codex";
> -    tag = "rust-v${finalAttrs.version}";
> +    rev = finalAttrs.buildCommit;

Why can't we pull the tag? Or why do you need the commit ID?
