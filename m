From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysboard: init at 9.9.9-unstable-2025-10-23
Date: Thu, 09 Apr 2026 03:18:54 +0000
Message-ID: <505159.rc3055289137@nixpkgs.nixlore.dev>
In-Reply-To: <505159.patch.6c44d79140d7@nixpkgs.nixlore.dev>
References: <505159@nixpkgs.nixlore.dev> <505159.patch.6c44d79140d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505159#discussion_r3055289137
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/sysboard/package.nix b/pkgs/by-name/sy/sysboard/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +  # In practice is 9.9.9, see comment below
> +  version = "0-unstable-2025-10-23";
> +
> +  src = fetchFromGitHub {
> +    owner = "System64fumo";
> +    repo = "sysboard";
> +    # Project doesn't use tags, this commit is current HEAD
> +    # used in other packages as 9.9.9

This comment isn't needed.
