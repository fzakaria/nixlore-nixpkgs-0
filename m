From: "AkosSeres" <AkosSeres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-cli: build from source and 0.14.2 -> 0.14.3
Date: Mon, 04 May 2026 18:25:47 +0000
Message-ID: <515962.rc3183611329@nixpkgs.nixlore.dev>
In-Reply-To: <515962.rc3178508202@nixpkgs.nixlore.dev>
References: <515962@nixpkgs.nixlore.dev> <515962.rc3178508202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515962#discussion_r3183611329
X-GitHub-Login: AkosSeres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-cli/libsignal-jni.nix b/pkgs/by-name/si/signal-cli/libsignal-jni.nix
> @@ -0,0 +1,78 @@
> [...]
> +  };
> +
> +  doCheck = false;
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/lib
> +    find target -name "libsignal_jni.so" -o -name "libsignal_jni.dylib" | head -1 | while read f; do

Fixed, thanks
