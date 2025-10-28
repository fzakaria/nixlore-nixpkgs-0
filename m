From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uhhyou-plugins: init at 0.67.0
Date: Tue, 28 Oct 2025 10:53:16 +0000
Message-ID: <456155.rc2469039718@nixpkgs.nixlore.dev>
In-Reply-To: <456155.patch.34cb8d1d0948@nixpkgs.nixlore.dev>
References: <456155@nixpkgs.nixlore.dev> <456155.patch.34cb8d1d0948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456155#discussion_r2469039718
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uh/uhhyou-plugins/package.nix b/pkgs/by-name/uh/uhhyou-plugins/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Collection of VST3 audio synthesis and processing plugins.";
> +    homepage = "https://ryukau.github.io/VSTPlugins/";
> +    license = lib.licenses.gpl3Only;
> +    platforms = lib.platforms.linux;
> +    maintainers = [ lib.maintainers.magnetophon ];

Nit (for potentially smaller future diffs): 

```suggestion
    maintainers = with lib.maintainers; [ magnetophon ];
```
