From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tal-noisemaker: init at 5.0.6
Date: Mon, 21 Jul 2025 02:42:30 +0000
Message-ID: <426895.rc2218091284@nixpkgs.nixlore.dev>
In-Reply-To: <426895.r3036360971@nixpkgs.nixlore.dev>
References: <426895@nixpkgs.nixlore.dev> <426895.r3036360971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426895#discussion_r2218091284
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/TAL-NoiseMaker/package.nix b/pkgs/by-name/ta/TAL-NoiseMaker/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  meta = with lib; {
> +    description = "Virtual analog synthesizer";
> +    homepage = "https://tal-software.com/products/TAL-NoiseMaker";
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> +    license = with licenses; [ unfree ];
> +    platforms = [ "x86_64-linux" ];
> +    maintainers = with maintainers; [ mrtnvgr ];
> +  };

```suggestion
  meta = {
    description = "Virtual analog synthesizer";
    homepage = "https://tal-software.com/products/TAL-NoiseMaker";
    sourceProvenance = lib.sourceTypes.binaryNativeCode;
    license = lib.licenses.unfree;
    platforms = [ "x86_64-linux" ];
    maintainers = with lib.maintainers; [ mrtnvgr ];
  };
```
