From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] khal: Fix build (#576161)
Date: Wed, 21 Oct 2026 03:31:22 +0000
Message-ID: <576662.rc4332754402@nixpkgs.nixlore.dev>
In-Reply-To: <576662.patch.8d96d132d1cf@nixpkgs.nixlore.dev>
References: <576662@nixpkgs.nixlore.dev> <576662.patch.8d96d132d1cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576662#discussion_r4332754402
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kh/khal/package.nix b/pkgs/by-name/kh/khal/package.nix
> @@ -63,9 +63,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
>      "doc"
>      "man"
>    ];
> +
> +  # TODO: revert once #573479 is on unstable

```suggestion
  # TODO: revert to [ "html" "man" ] once #573479 is on unstable
```
yeah i know i told you this, sorry, we should probably be clear about what the revert is for
