From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nuklear: init at 4.13.3
Date: Mon, 19 Oct 2026 03:39:11 +0000
Message-ID: <575813.rc4310122232@nixpkgs.nixlore.dev>
In-Reply-To: <575813.patch.79727d12486b@nixpkgs.nixlore.dev>
References: <575813@nixpkgs.nixlore.dev> <575813.patch.79727d12486b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575813#discussion_r4310122232
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/nuklear/package.nix b/pkgs/by-name/nu/nuklear/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Immediate-Mode-UI";
> +    repo = "Nuklear";
> +    rev = "refs/tags/v${finalAttrs.version}";
> +    sha256 = "1dcdp57p2rfw12pxy0rim6wnc092n35rdyiil7a2jl7xbmnzqr7a";
> +  };
> +
> +  dontBuild = true;

```suggestion
```

No need to modify the standard environment unless it's necessary.
