From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] electron-{source,bin,chromedriver}: updates
Date: Wed, 12 Nov 2025 13:21:37 +0000
Message-ID: <459455.rc2518290659@nixpkgs.nixlore.dev>
In-Reply-To: <459455.patch.6236808dd4af@nixpkgs.nixlore.dev>
References: <459455@nixpkgs.nixlore.dev> <459455.patch.6236808dd4af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459455#discussion_r2518290659
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
> @@ -2665,15 +2665,15 @@
> [...]
> +            "version": "142.0.7444.59"
>          },
>          "chromium_npm_hash": "sha256-i1eQ4YlrWSgY522OlFtGDDPmxE2zd1hDM03AzR8RafE=",
>          "deps": {
>              "src": {
>                  "args": {
> -                    "hash": "sha256-/gjznJOMyWs7kaUquYf4c1peCi3P6LQXnHUGdLROtz4=",
> -                    "postFetch": "rm -rf $(find $out/third_party/blink/web_tests ! -name BUILD.gn -mindepth 1 -maxdepth 1); rm -r $out/content/test/data; rm -rf $out/courgette/testdata; rm -r $out/extensions/test/data; rm -r $out/media/test/data; ",

This should have been caught in my review, sorry.
