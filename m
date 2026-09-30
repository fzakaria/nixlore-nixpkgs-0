From: "dvn0" <dvn0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdht: init at 0.28
Date: Wed, 30 Sep 2026 12:07:09 +0000
Message-ID: <568362.rc4144381126@nixpkgs.nixlore.dev>
In-Reply-To: <568362.rc4144322276@nixpkgs.nixlore.dev>
References: <568362@nixpkgs.nixlore.dev> <568362.rc4144322276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568362#discussion_r4144381126
X-GitHub-Login: dvn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libdht/package.nix b/pkgs/by-name/li/libdht/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  pname = "libdht";
> +  version = "0.28";
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "jech";
> +    repo = "dht";
> +    tag = "dht-" + finalAttrs.version;

Oops, missed this... Already updated 2 other PRs where I was trying this out today. Will change.
