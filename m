From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlequalizer: init at 1.0.0
Date: Thu, 13 Nov 2025 08:04:52 +0000
Message-ID: <459902.rc2522164164@nixpkgs.nixlore.dev>
In-Reply-To: <459902.patch.77aa2ebe23f3@nixpkgs.nixlore.dev>
References: <459902@nixpkgs.nixlore.dev> <459902.patch.77aa2ebe23f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459902#discussion_r2522164164
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zl/zlequalizer/package.nix b/pkgs/by-name/zl/zlequalizer/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +      runHook postInstall
> +    '';
> +
> +  meta = {
> +    homepage = "https://zl-audio.github.io/plugins/zlequalizer2/";
> +    description = "Versatile equalizer plugin for VST3, LV2 and standalone";
> +    license = [ lib.licenses.agpl3Plus ];
> +    maintainers = [ lib.maintainers.magnetophon ];

In case someone in the future will wish to join you here, minimize that potential diff with:

```suggestion
    maintainers = with lib.maintainers; [
      magnetophon
    ];
```
