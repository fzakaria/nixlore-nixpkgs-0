From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.aiortc: init at 1.14.0
Date: Sat, 15 Nov 2025 03:53:20 +0000
Message-ID: <460388.rc2529518985@nixpkgs.nixlore.dev>
In-Reply-To: <460388.patch.167a3af2f421@nixpkgs.nixlore.dev>
References: <460388@nixpkgs.nixlore.dev> <460388.patch.167a3af2f421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460388#discussion_r2529518985
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiortc/default.nix b/pkgs/development/python-modules/aiortc/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "WebRTC and ORTC implementation for Python using asyncio";
> +    homepage = "https://github.com/aiortc/aiortc";
> +    license = lib.licenses.bsd3;
> +    maintainers = with lib.maintainers; [ gesperon ];
> +    platforms = platforms.unix;

```suggestion
```
