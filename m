From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.helion: 0.3.2 -> 1.0.0
Date: Mon, 06 Apr 2026 22:09:23 +0000
Message-ID: <507373.rc3041935152@nixpkgs.nixlore.dev>
In-Reply-To: <507373.patch.adf584d0443a@nixpkgs.nixlore.dev>
References: <507373@nixpkgs.nixlore.dev> <507373.patch.adf584d0443a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507373#discussion_r3041935152
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/helion/default.nix b/pkgs/development/python-modules/helion/default.nix
> @@ -43,12 +42,11 @@ buildPythonPackage (finalAttrs: {
>  
>    dependencies = [
>      filecheck
> +    numpy
>      psutil
>      rich
>      scikit-learn
>      torch

Does not depend on torch?
