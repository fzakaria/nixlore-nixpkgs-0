From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libvfn: init at 5.1.0
Date: Fri, 15 Aug 2025 01:59:32 +0000
Message-ID: <433639.rc2278073276@nixpkgs.nixlore.dev>
In-Reply-To: <433639.patch.44d00e69a952@nixpkgs.nixlore.dev>
References: <433639@nixpkgs.nixlore.dev> <433639.patch.44d00e69a952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433639#discussion_r2278073276
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libvfn/package.nix b/pkgs/by-name/li/libvfn/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "SamsungDS";
> +    repo = "libvfn";
> +    rev = "v${version}";
> +    hash = "sha256-CEVjJVeDEEJcJX2/6fwKGBHDsxgN+pL7fJWvQ+iCh3Y=";
> +  };
> +

```suggestion

  strictDeps = true;

```
