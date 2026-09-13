From: "sotormd" <sotormd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tildefriends: init
Date: Sun, 13 Sep 2026 09:10:05 +0000
Message-ID: <550762.rc3999264338@nixpkgs.nixlore.dev>
In-Reply-To: <550762.patch.62e25ac93145@nixpkgs.nixlore.dev>
References: <550762@nixpkgs.nixlore.dev> <550762.patch.62e25ac93145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550762#discussion_r3999264338
X-GitHub-Login: sotormd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tildefriends/package.nix b/pkgs/by-name/ti/tildefriends/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    hash = "sha256-VK1hSnhw1v8kX6zxt4zrknS2MA1Qphtf71CC1IL75EQ=";
> +  };
> +
> +  nativeBuildInputs = [
> +    gnumake
> +    openssl
> +    which
> +  ];

```suggestion
  nativeBuildInputs = [
    which
  ];
  
  buildInputs = [
    openssl
  ];
```

`nativeBuildInputs` is for build-time-only dependencies. also, `gnumake` is already provided by the `stdenv`.
