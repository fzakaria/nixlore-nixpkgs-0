From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] piliplus: init at 1.1.4.1
Date: Wed, 27 Aug 2025 14:40:01 +0000
Message-ID: <436676.rc2304156746@nixpkgs.nixlore.dev>
In-Reply-To: <436676.rc2303768254@nixpkgs.nixlore.dev>
References: <436676@nixpkgs.nixlore.dev> <436676.rc2303768254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436676#discussion_r2304156746
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/piliplus/package.nix b/pkgs/by-name/pi/piliplus/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +  alsa-lib,
> +  mpv-unwrapped,
> +  libplacebo,
> +}:
> +
> +let
> +  version = "1.1.4.1";
> +  rev = "288d554de9bd79ed52582d95517a3d2ea59e6e06";

I see; I'll continue the conversation at [this suggestion](https://github.com/NixOS/nixpkgs/pull/436676#discussion_r2303804699) which is actionable and resolve this.
