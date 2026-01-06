From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passage: Make getopt available in PATH in wrapper
Date: Tue, 06 Jan 2026 13:13:49 +0000
Message-ID: <477217.rc2664886172@nixpkgs.nixlore.dev>
In-Reply-To: <477217.rc2664727179@nixpkgs.nixlore.dev>
References: <477217@nixpkgs.nixlore.dev> <477217.rc2664727179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477217#discussion_r2664886172
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/passage/package.nix b/pkgs/by-name/pa/passage/package.nix
> @@ -44,6 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
>        age
>        coreutils
>        findutils
> +      getopt

While I'd expect those to be compatible, I'd want us to ship the getopt people also have on their system (from util-linux) rather than some random implementation that exists for whatever reason in nixpkgs.
