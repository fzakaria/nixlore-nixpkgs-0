From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gguf: fix gguf-editor-gui
Date: Wed, 27 May 2026 13:11:56 +0000
Message-ID: <524827.rc3310961734@nixpkgs.nixlore.dev>
In-Reply-To: <524827.patch.46e4896a4752@nixpkgs.nixlore.dev>
References: <524827@nixpkgs.nixlore.dev> <524827.patch.46e4896a4752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524827#discussion_r3310961734
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gguf/default.nix b/pkgs/development/python-modules/gguf/default.nix
> @@ -36,6 +36,7 @@ buildPythonPackage (finalAttrs: {
>  
>    dependencies = [
>      numpy
> +    pyside6

This is part of the optional-dependencies gui. We should reuse that https://github.com/ggml-org/llama.cpp/blob/master/gguf-py/pyproject.toml#L29
