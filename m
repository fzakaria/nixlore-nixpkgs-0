From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ultrastardx: on darwin
Date: Mon, 17 Aug 2026 18:25:00 +0000
Message-ID: <521960.rc3797821111@nixpkgs.nixlore.dev>
In-Reply-To: <521960.patch.73164ed021c5@nixpkgs.nixlore.dev>
References: <521960@nixpkgs.nixlore.dev> <521960.patch.73164ed021c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521960#discussion_r3797821111
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ul/ultrastardx/package.nix b/pkgs/by-name/ul/ultrastardx/package.nix
> @@ -36,41 +36,67 @@ let
>      sqlite
>      lua
>      zlib
> +    ffmpeg
> +  ]
> +  ++ lib.optionals stdenv.isLinux [

```suggestion
  ++ lib.optionals stdenv.hostPlatform.isLinux [
```

And for the rest.
