From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-pray: init at 0.1.13
Date: Tue, 14 Oct 2025 13:33:47 +0000
Message-ID: <451927.rc2429215738@nixpkgs.nixlore.dev>
In-Reply-To: <451927.patch.16a7364da6b6@nixpkgs.nixlore.dev>
References: <451927@nixpkgs.nixlore.dev> <451927.patch.16a7364da6b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451927#discussion_r2429215738
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-pray/package.nix b/pkgs/by-name/go/go-pray/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  ];
> +
> +  preBuild = ''
> +    ldflags+=" -X github.com/0xzer0x/go-pray/internal/version.buildTime=$(date -u -d "@$SOURCE_DATE_EPOCH" "+%Y-%m-%dT%H:%M:%SZ")"
> +  '';
> +
> +  buildInputs = [ alsa-lib ];
> +

```suggestion
```
