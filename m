From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cliamp: init at 1.20.1
Date: Wed, 11 Mar 2026 18:08:31 +0000
Message-ID: <497321.rc2920083946@nixpkgs.nixlore.dev>
In-Reply-To: <497321.patch.f5b809a0e94a@nixpkgs.nixlore.dev>
References: <497321@nixpkgs.nixlore.dev> <497321.patch.f5b809a0e94a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497321#discussion_r2920083946
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cliamp/package.nix b/pkgs/by-name/cl/cliamp/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    makeWrapper
> +  ];
> +
> +  buildInputs = [
> +    alsa-lib
> +    libogg
> +    libvorbis
> +    ffmpeg

```suggestion
```

Linking `ffmpeg` shouldn't do anything in this case. The wrapper already takes care of providing it at run time.
