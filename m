From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filen-desktop: 3.0.41 -> 3.0.47, build from source not binary
Date: Thu, 04 Sep 2025 21:13:00 +0000
Message-ID: <437604.rc2323560103@nixpkgs.nixlore.dev>
In-Reply-To: <437604.patch.0c61a5ac88ab@nixpkgs.nixlore.dev>
References: <437604@nixpkgs.nixlore.dev> <437604.patch.0c61a5ac88ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437604#discussion_r2323560103
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filen-desktop/package.nix b/pkgs/by-name/fi/filen-desktop/package.nix
> @@ -1,54 +1,119 @@
> [...]
> +    rev = "v${packageVersion}";
> +    hash = "sha256-WS9JqErfsRtt6zF+LrKkpiscJ25MRXmRxmIm3GH6xf0=";
> +  };
> +
> +  npmDepsHash = "sha256-+Ul2z6faZvAeCHq35janVTUNoqTQ5JNDeLbCV220nFU=";
> +  npmBuildScript = "build";
> +
> +  # Prevent attempts to download electron binaries during build

```suggestion
```
self documenting with names of properties
