From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitnapped: init at 0.1.4
Date: Fri, 09 Jan 2026 08:29:49 +0000
Message-ID: <478276.rc2675296168@nixpkgs.nixlore.dev>
In-Reply-To: <478276.patch.4935c497ebd7@nixpkgs.nixlore.dev>
References: <478276@nixpkgs.nixlore.dev> <478276.patch.4935c497ebd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478276#discussion_r2675296168
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitnapped/package.nix b/pkgs/by-name/gi/gitnapped/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    repo = "gitnapped";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-DkKei7PnQnF+0odsPwJJ/pwO/yqdZGRrJQcdIMQ/3uI=";
> +  };
> +
> +  cargoHash = "sha256-AIYDgjDYOwIi6KK5GzMF5UWYe9h7mGNONdwtlNygod4=";
> +
> +  nativeBuildInputs = [ makeWrapper ];

I believe `makeBinaryWrapper` is preferred here: https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv/stdenv.chapter.md?plain=1#L1180.
