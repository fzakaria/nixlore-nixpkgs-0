From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: remove compatibility layer for directly specified `CGO_ENABLED`
Date: Sun, 21 Sep 2025 08:59:19 +0000
Message-ID: <441828.rc2366125911@nixpkgs.nixlore.dev>
In-Reply-To: <441828.patch.3c9b0f85a4e2@nixpkgs.nixlore.dev>
References: <441828@nixpkgs.nixlore.dev> <441828.patch.3c9b0f85a4e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441828#discussion_r2366125911
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -38,6 +38,9 @@
>  
>  - `python3Packages.bjoern` has been removed, as the upstream is unmaintained and it depends on a 14-year-old version of http-parser with numerous vulnerabilities.
>  
> +- `buildGoModule` removes the compatibility layer of `CGO_ENABLED` not specified via `env`.
> +  Specifying `CGO_ENABLED` directly now results in an error.

How does it result in an error? I can't see it from the code.
