From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] open-webui: fix build
Date: Wed, 03 Sep 2025 10:48:52 +0000
Message-ID: <438551.rc2318583191@nixpkgs.nixlore.dev>
In-Reply-To: <438551.patch.3f31d64ddf68@nixpkgs.nixlore.dev>
References: <438551@nixpkgs.nixlore.dev> <438551.patch.3f31d64ddf68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438551#discussion_r2318583191
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rapidocr-onnxruntime/default.nix b/pkgs/development/python-modules/rapidocr-onnxruntime/default.nix
> @@ -64,51 +62,63 @@ buildPythonPackage {
> [...]
>    postPatch = ''
> -    mkdir -p rapidocr/models
> +    mv setup_onnxruntime.py setup.py
>  
> -    ln -s ${models}/* rapidocr/models
> +    ln -s ${models}/* rapidocr_onnxruntime/models
>  
>      # Magic patch from upstream - what does this even do??

```suggestion
```
