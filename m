From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] electron-source: updates, use yarn-berry; electron-{bin,chromedriver}: updates
Date: Wed, 21 Jan 2026 01:18:54 +0000
Message-ID: <482072.rc2710617178@nixpkgs.nixlore.dev>
In-Reply-To: <482072.rc2710415511@nixpkgs.nixlore.dev>
References: <482072@nixpkgs.nixlore.dev> <482072.rc2710415511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482072#discussion_r2710617178
X-GitHub-Login: TomaSajt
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

After clearing the `~/.cache/gclient2nix/` and `pkgs/development/tools/electron/cache`  directories, the hash is calculated to be `sha256-G26FBs7fMhmuMiaE5ox2JKI9lfv7BbSMh9UMafhsAhE=`. Pushed a fix.

Not sure what happened to get the wrong hash.
