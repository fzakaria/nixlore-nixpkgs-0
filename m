From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cups-brother-dcpt300: init at 3.0.2-0
Date: Mon, 05 Oct 2026 21:05:13 +0000
Message-ID: <570293.rc4188793922@nixpkgs.nixlore.dev>
In-Reply-To: <570293.patch.ee10d6c4227c@nixpkgs.nixlore.dev>
References: <570293@nixpkgs.nixlore.dev> <570293.patch.ee10d6c4227c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570293#discussion_r4188793922
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cups-brother-dcpt300/package.nix b/pkgs/by-name/cu/cups-brother-dcpt300/package.nix
> @@ -0,0 +1,240 @@
> [...]
> +    ];
> +    maintainers = with lib.maintainers; [ righita ];
> +    platforms = [
> +      "x86_64-linux"
> +      "i686-linux"
> +    ];
> +    homepage = "https://www.brother.com/";
> +  };

Add a link to the changelog.
Examples:

`changelog = "https://github.com/xxx/yyy/blob/${src.rev}/CHANGELOG.md";`
`changelog = "https://github.com/xxx/yyy/releases/tag/${finalAttrs.src.tag}";`
