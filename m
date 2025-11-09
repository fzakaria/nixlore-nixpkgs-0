From: "bandithedoge" <bandithedoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlsplitter: init at 0.2.0
Date: Sun, 09 Nov 2025 10:16:06 +0000
Message-ID: <459971.rc2507828234@nixpkgs.nixlore.dev>
In-Reply-To: <459971.patch.845bb0154c4a@nixpkgs.nixlore.dev>
References: <459971@nixpkgs.nixlore.dev> <459971.patch.845bb0154c4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459971#discussion_r2507828234
X-GitHub-Login: bandithedoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zl/zlsplitter/package.nix b/pkgs/by-name/zl/zlsplitter/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +    install -Dm755 "ZLSplitter_artefacts/Release/Standalone/ZL Splitter" $out/bin/
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    homepage = "https://zl-audio.github.io/plugins/zlsplitter/";
> +    description = "versatile splitter plugin for VST3, LV2 and standalone";

nit: should be capitalized

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
