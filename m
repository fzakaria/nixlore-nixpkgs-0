From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stag-id3: init at 1.0
Date: Mon, 06 Oct 2025 14:44:57 +0000
Message-ID: <449102.rc2406756989@nixpkgs.nixlore.dev>
In-Reply-To: <449102.patch.a6568482d61c@nixpkgs.nixlore.dev>
References: <449102@nixpkgs.nixlore.dev> <449102.patch.a6568482d61c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449102#discussion_r2406756989
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stag-id3/package.nix b/pkgs/by-name/st/stag-id3/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    ncurses
> +    taglib
> +    zlib
> +  ];
> +
> +  buildPhase = ''
> +    make all
> +  '';

```suggestion
```
already runs by default
