From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlequalizer: init at 1.0.0
Date: Thu, 13 Nov 2025 09:33:56 +0000
Message-ID: <459902.rc2522573031@nixpkgs.nixlore.dev>
In-Reply-To: <459902.patch.77aa2ebe23f3@nixpkgs.nixlore.dev>
References: <459902@nixpkgs.nixlore.dev> <459902.patch.77aa2ebe23f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459902#discussion_r2522573031
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zl/zlequalizer/package.nix b/pkgs/by-name/zl/zlequalizer/package.nix
> @@ -0,0 +1,123 @@
> [...]
> +    mkdir -p $out/bin/
> +
> +    cp -r "ZLEqualizer_artefacts/Release/LV2/ZL Equalizer 2.lv2" $out/lib/lv2/
> +    cp -r "ZLEqualizer_artefacts/Release/VST3/ZL Equalizer 2.vst3" $out/lib/vst3/
> +    install -Dm755 "ZLEqualizer_artefacts/Release/Standalone/ZL Equalizer 2" $out/bin/
> +  ''
> +  + lib.optionalString clangStdenv.hostPlatform.isDarwin ''
> +    runHook preInstall

Small copy/paste mistake!
