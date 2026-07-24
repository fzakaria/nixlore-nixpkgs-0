From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paperless-ngx: 2.20.15 -> 3.0.4
Date: Fri, 24 Jul 2026 00:29:48 +0000
Message-ID: <544859.rc3642198816@nixpkgs.nixlore.dev>
In-Reply-To: <544859.rc3642054215@nixpkgs.nixlore.dev>
References: <544859@nixpkgs.nixlore.dev> <544859.rc3642054215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544859#discussion_r3642198816
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
> @@ -160,13 +140,20 @@ pythonPackages.buildPythonApplication (finalAttrs: {
> [...]
>        httpx-oauth
> +      ijson
>        imap-tools
> -      inotifyrecursive
>        jinja2
>        langdetect
> +      llama-index-core
> +      llama-index-embeddings-huggingface

That was due to a commit on my forked branch which was really hairy to debug 😅
