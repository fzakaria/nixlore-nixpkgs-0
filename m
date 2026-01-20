From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] electron-source: updates, use yarn-berry; electron-{bin,chromedriver}: updates
Date: Tue, 20 Jan 2026 23:23:27 +0000
Message-ID: <482072.rc2710415511@nixpkgs.nixlore.dev>
In-Reply-To: <482072.patch.707e8a27368c@nixpkgs.nixlore.dev>
References: <482072@nixpkgs.nixlore.dev> <482072.patch.707e8a27368c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482072#discussion_r2710415511
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
> @@ -2665,15 +2665,15 @@
> [...]
> +            "version": "142.0.7444.235"
>          },
>          "chromium_npm_hash": "sha256-i1eQ4YlrWSgY522OlFtGDDPmxE2zd1hDM03AzR8RafE=",
>          "deps": {
>              "src": {
>                  "args": {
> -                    "hash": "sha256-nRZWCvoGYS4gxoJidkKGqTMGUuFfXfhIrHc3j/xRlaI=",
> +                    "hash": "sha256-yE3ykPVRfqftDopLF4bW4GoMfNq/Kf8ekMluK1Fi4ek=",

```
error: hash mismatch in fixed-output derivation '/nix/store/x4gx18a59h353g6jl5cjsps3bh6nwhjy-source.drv':
           likely URL: (unknown)
            specified: sha256-yE3ykPVRfqftDopLF4bW4GoMfNq/Kf8ekMluK1Fi4ek=
                  got: sha256-G26FBs7fMhmuMiaE5ox2JKI9lfv7BbSMh9UMafhsAhE=
```
