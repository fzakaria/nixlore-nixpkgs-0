From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atto: init at 1.22-unstable-2026-10-29
Date: Sat, 07 Nov 2026 19:44:31 +0000
Message-ID: <580825.rc4503471861@nixpkgs.nixlore.dev>
In-Reply-To: <580825.patch.6d00634f5d00@nixpkgs.nixlore.dev>
References: <580825@nixpkgs.nixlore.dev> <580825.patch.6d00634f5d00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580825#discussion_r4503471861
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atto/package.nix b/pkgs/by-name/at/atto/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  outputs = [
> +    "out"
> +    "man"
> +  ];
> +
> +  buildInputs = [ ncurses ];
> +
> +  env.NIX_CFLAGS_COMPILE = "-D_DEFAULT_SOURCE -D_DARWIN_C_SOURCE";

shouldn't the darwin flag only be enabled on darwin machines
