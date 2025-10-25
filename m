From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ducker: init at 0.5.4
Date: Sat, 25 Oct 2025 14:35:46 +0000
Message-ID: <455513.rc2462861412@nixpkgs.nixlore.dev>
In-Reply-To: <455513.patch.6101630b25a9@nixpkgs.nixlore.dev>
References: <455513@nixpkgs.nixlore.dev> <455513.patch.6101630b25a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455513#discussion_r2462861412
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/ducker/package.nix b/pkgs/by-name/du/ducker/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-Fy9GoV5M26wQVCuGrJuX6kjPcql9VKz4xXMttbJ9/KI=";
> +  };
> +
> +  cargoHash = "sha256-GWF5jyTAH7bWOqi3WetEv3gIJ0PmMQoV6+7p+TwgQY8=";
> +
> +  # There are no tests
> +  doCheck = false;

```suggestion
```
there is no point in disabling checks if there are none.
