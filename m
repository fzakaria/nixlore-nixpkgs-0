From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zeroclaw: 0.5.1 -> 0.6.5
Date: Mon, 30 Mar 2026 11:16:30 +0000
Message-ID: <504655.rc3009139496@nixpkgs.nixlore.dev>
In-Reply-To: <504655.patch.7f4554ab5cf9@nixpkgs.nixlore.dev>
References: <504655@nixpkgs.nixlore.dev> <504655.patch.7f4554ab5cf9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504655#discussion_r3009139496
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zeroclaw/zeroclaw-web/default.nix b/pkgs/by-name/ze/zeroclaw/zeroclaw-web/default.nix
> @@ -2,16 +2,15 @@
>    buildNpmPackage,
>    src,
>    version,
> +  npmDepsHash,

Passing the hash of a derivation as parameter is not a practice we want to spread in `NixOS/nixpkgs`, perhaps you should either ask on Matrix or Discourse for an alternative.
