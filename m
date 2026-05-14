From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resonarium: init at 0.0.11
Date: Thu, 14 May 2026 22:16:50 +0000
Message-ID: <520195.rc3244597857@nixpkgs.nixlore.dev>
In-Reply-To: <520195.patch.49dc5dbdedb0@nixpkgs.nixlore.dev>
References: <520195@nixpkgs.nixlore.dev> <520195.patch.49dc5dbdedb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520195#discussion_r3244597857
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/resonarium/package.nix b/pkgs/by-name/re/resonarium/package.nix
> @@ -0,0 +1,224 @@
> [...]
> +  libGL,
> +  libjack2,
> +  libX11,
> +  libXcursor,
> +  libXext,
> +  libXi,
> +  libXinerama,
> +  libXrandr,

```suggestion
  libx11,
  libxcursor,
  libxext,
  libxi,
  libxinerama,
  libxrandr,
```

See

https://github.com/NixOS/nixpkgs/blob/171c11d2f86b4579fc4b4cd69590016bf23684a1/pkgs/top-level/aliases.nix#L1157-L1186.
