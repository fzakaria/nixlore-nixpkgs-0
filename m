From: "dunxen" <dunxen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librevna: init at 1.6.5
Date: Fri, 24 Jul 2026 08:57:18 +0000
Message-ID: <538033.rc3644204141@nixpkgs.nixlore.dev>
In-Reply-To: <538033.patch.7f5f0ef80652@nixpkgs.nixlore.dev>
References: <538033@nixpkgs.nixlore.dev> <538033.patch.7f5f0ef80652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538033#discussion_r3644204141
X-GitHub-Login: dunxen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/librevna/package.nix b/pkgs/by-name/li/librevna/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +      categories = [
> +        "Science"
> +        "Engineering"
> +        "Electronics"
> +      ];
> +    })
> +  ];
> +

Upstream already provides a .desktop, so I preferred to use that directly in #446590 in the preInstall hook for linux case to avoid possible future drift. It only required a single path fix in `postPatch`.
