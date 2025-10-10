From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_abc-verifier:_unstable-2023-10-13_=E2=86=92_0.5?= =?utf-8?q?5?=
Date: Fri, 10 Oct 2025 07:03:45 +0000
Message-ID: <450176.rc2418706593@nixpkgs.nixlore.dev>
In-Reply-To: <450176.rc2416331358@nixpkgs.nixlore.dev>
References: <450176@nixpkgs.nixlore.dev> <450176.rc2416331358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450176#discussion_r2418706593
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/minisat/package.nix b/pkgs/by-name/mi/minisat/package.nix
> @@ -6,17 +6,23 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "stp";
>      repo = "minisat";
> -    rev = "releases/${version}";
> -    sha256 = "14vcbjnlia00lpyv2fhbmw3wbc9bk9h7bln9zpyc3nwiz5cbjz4a";
> +    tag = "releases/${finalAttrs.version}";
> +    hash = "sha256:14vcbjnlia00lpyv2fhbmw3wbc9bk9h7bln9zpyc3nwiz5cbjz4a";

I’ve just changed it to SRI format.
