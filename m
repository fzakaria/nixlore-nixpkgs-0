From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] civetweb: Add configurable build flags
Date: Mon, 29 Jun 2026 12:50:32 +0000
Message-ID: <534548.rc3491808635@nixpkgs.nixlore.dev>
In-Reply-To: <534548.rc3488139947@nixpkgs.nixlore.dev>
References: <534548@nixpkgs.nixlore.dev> <534548.rc3488139947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534548#discussion_r3491808635
X-GitHub-Login: jlesquembre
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

Right, probably it makes more sense to enable it by default, I'm changing it
