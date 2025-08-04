From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ckb: init at 0.202.0
Date: Mon, 04 Aug 2025 08:07:16 +0000
Message-ID: <430842.rc2250736026@nixpkgs.nixlore.dev>
In-Reply-To: <430842.patch.ecbf80d159ec@nixpkgs.nixlore.dev>
References: <430842@nixpkgs.nixlore.dev> <430842.patch.ecbf80d159ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430842#discussion_r2250736026
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ck/ckb/package.nix b/pkgs/by-name/ck/ckb/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    hash = "sha256-LE+w5RHkDk+1Zu2RZgPyHbHJ92C1oAxGEcVc3Qo2lQc=";
> +  };
> +
> +  cargoHash = "sha256-R7XV//e6n6afbad7HgwlcNwQRdO0xFZ0UGy1SU294Fs=";
> +
> +  buildFeatures = [
> +  ]
> +  ++ lib.optionals (stdenv.hostPlatform.isDarwin) [ "portable" ];

```suggestion
  buildFeatures = lib.optionals stdenv.hostPlatform.isDarwin [ "portable" ];
```
