From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tetro-tui: init at 3.6.1
Date: Tue, 14 Jul 2026 20:28:01 +0000
Message-ID: <541695.rc3582397371@nixpkgs.nixlore.dev>
In-Reply-To: <541695.patch.3fb03118994a@nixpkgs.nixlore.dev>
References: <541695@nixpkgs.nixlore.dev> <541695.patch.3fb03118994a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541695#discussion_r3582397371
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tetro-tui/package.nix b/pkgs/by-name/te/tetro-tui/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  cargoHash = "sha256-LTHokF9T7nRvvzfQWSL9igTHmvV+w40Pm4z/i0y7goA=";
> +
> +  meta = {
> +    description = "Terminal-based tetromino-stacking game";
> +    homepage = "https://github.com/Strophox/tetro-tui";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ yarn ];
> +    platforms = lib.platforms.all;

```suggestion
```

`buildRustPackage` has a nice default here:

https://github.com/NixOS/nixpkgs/blob/6fadb09232f2c60e39cee074970543b32539fbbe/pkgs/build-support/rust/build-rust-package/default.nix#L180-L181
