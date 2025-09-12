From: "pillowtrucker" <pillowtrucker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crow-translate: 3.1.0 -> 4.0.2
Date: Fri, 12 Sep 2025 18:43:58 +0000
Message-ID: <441512.rc2345140003@nixpkgs.nixlore.dev>
In-Reply-To: <441512.rc2344285430@nixpkgs.nixlore.dev>
References: <441512@nixpkgs.nixlore.dev> <441512.rc2344285430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441512#discussion_r2345140003
X-GitHub-Login: pillowtrucker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crow-translate/package.nix b/pkgs/by-name/cr/crow-translate/package.nix
> @@ -5,65 +5,86 @@
> [...]
> +    tesseract5
> +    qt6.qtbase
> +    qt6.qtmultimedia
> +    qt6.qtscxml
> +    qt6.qtspeech
> +    fmt
> +    spdlog
> +    onnxruntime

I don't actually understand what the "finalAttrs.passthru" part there is doing, is the way I did it in the commit I've just pushed OK?
