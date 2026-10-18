From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] project-midas: init at 1.0.1
Date: Sun, 18 Oct 2026 07:04:24 +0000
Message-ID: <575444.rc4306115921@nixpkgs.nixlore.dev>
In-Reply-To: <575444.patch.712da835b3a2@nixpkgs.nixlore.dev>
References: <575444@nixpkgs.nixlore.dev> <575444.patch.712da835b3a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575444#discussion_r4306115921
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/project-midas/package.nix b/pkgs/by-name/pr/project-midas/package.nix
> @@ -0,0 +1,206 @@
> [...]
> +    # SDL2-style text input is on by default, which makes Wayland input methods
> +    # (KDE + IBus) eat every alphanumeric key, so only the fixed keys (Escape,
> +    # F1, grave) kept working. Same workaround as perfect_dark's inputInit, see
> +    # https://github.com/libsdl-org/SDL/issues/14195.
> +    ./0003-Switch-text-input-off-after-init.patch
> +  ];
> +
> +  strictDeps = true;

```suggestion
  strictDeps = true;
  __structuredAttrs = true;
```
