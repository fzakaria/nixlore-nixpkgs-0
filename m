From: "pillowtrucker" <pillowtrucker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crow-translate: 3.1.0 -> 4.0.2
Date: Fri, 12 Sep 2025 18:34:35 +0000
Message-ID: <441512.rc2345122048@nixpkgs.nixlore.dev>
In-Reply-To: <441512.rc2344285430@nixpkgs.nixlore.dev>
References: <441512@nixpkgs.nixlore.dev> <441512.rc2344285430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441512#discussion_r2345122048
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

the onnxruntime static build with WITH_PIPER_TTS=OFF is probably an upstream regression I introduced and didn't notice, the problem there was that on OpenSUSE CI onnxruntime is not available because they don't want to build it..
