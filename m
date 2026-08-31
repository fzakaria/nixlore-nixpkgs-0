From: "thetayloredman" <thetayloredman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dcpomatic: init at 2.19.1
Date: Mon, 31 Aug 2026 01:48:01 +0000
Message-ID: <554828.rc3891200278@nixpkgs.nixlore.dev>
In-Reply-To: <554828.rc3888178767@nixpkgs.nixlore.dev>
References: <554828@nixpkgs.nixlore.dev> <554828.rc3888178767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554828#discussion_r3891200278
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dc/dcpomatic/package.nix b/pkgs/by-name/dc/dcpomatic/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +  libdcp = import ./libdcp.nix (args // { inherit libcxml asdcplib; });
> +in
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "dcpomatic";
> +  version = "2.19.1";
> +
> +  src = fetchgit {
> +    url = "https://git.carlh.net/git/dcpomatic";

It does have a web git, https://git.carlh.net/cgit/dcpomatic. It is on the `cgit` path instead
