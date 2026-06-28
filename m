From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] civetweb: Add configurable build flags
Date: Sun, 28 Jun 2026 15:53:55 +0000
Message-ID: <534548.rc3488139947@nixpkgs.nixlore.dev>
In-Reply-To: <534548.patch.18805c92c362@nixpkgs.nixlore.dev>
References: <534548@nixpkgs.nixlore.dev> <534548.patch.18805c92c362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534548#discussion_r3488139947
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/civetweb/package.nix b/pkgs/by-name/ci/civetweb/package.nix
> @@ -4,6 +4,13 @@
> [...]
>    fetchpatch,
>    cmake,
> +  zlib,
> +  versionCheckHook,
> +
> +  withZlib ? true,
> +  withUnixSockets ? false,
> +  withWebSockets ? false,

Why not enable them per default and all the time?
