From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] voicevox{,-engine}: 0.25.0 -> 0.25.1; voicevox-core: update modelVersion 0.16.1 -> 0.16.3
Date: Mon, 05 Jan 2026 18:58:55 +0000
Message-ID: <477191.rc2662504114@nixpkgs.nixlore.dev>
In-Reply-To: <477191.rc2662413903@nixpkgs.nixlore.dev>
References: <477191@nixpkgs.nixlore.dev> <477191.rc2662413903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477191#discussion_r2662504114
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/voicevox-core/package.nix b/pkgs/by-name/vo/voicevox-core/package.nix
> @@ -77,6 +77,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
>  
>        # convert multipart zip archive into single file
>        python scripts/merge_vvm.py
> +
> +      # Exclude VOICEVOX Nemo models
> +      rm vvms/n*

Thanks. Could you perhaps add some of this info to the comment for more clarity?
