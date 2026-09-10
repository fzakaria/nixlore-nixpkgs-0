From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] civetweb: add configurable build flags, use versionCheckHook at installCheckPhase
Date: Thu, 10 Sep 2026 23:08:23 +0000
Message-ID: <561959.rc3984281659@nixpkgs.nixlore.dev>
In-Reply-To: <561959.patch.c6211eb66e6c@nixpkgs.nixlore.dev>
References: <561959@nixpkgs.nixlore.dev> <561959.patch.c6211eb66e6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561959#discussion_r3984281659
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/civetweb/package.nix b/pkgs/by-name/ci/civetweb/package.nix
> @@ -4,6 +4,12 @@
>    fetchFromGitHub,
>    fetchpatch,
>    cmake,
> +  zlib,
> +  versionCheckHook,
> +
> +  withZlib ? false,

Do we really need to have 3 options for that?
