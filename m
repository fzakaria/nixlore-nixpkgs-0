From: "urbas" <urbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.mypyllant: 0.9.18 -> 0.9.19
Date: Fri, 24 Jul 2026 12:36:58 +0000
Message-ID: <545224.rc3645344047@nixpkgs.nixlore.dev>
In-Reply-To: <545224.patch.c8e953f1d854@nixpkgs.nixlore.dev>
References: <545224@nixpkgs.nixlore.dev> <545224.patch.c8e953f1d854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545224#discussion_r3645344047
X-GitHub-Login: urbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mypyllant/default.nix b/pkgs/development/python-modules/mypyllant/default.nix
> @@ -24,16 +24,16 @@
>    requests,
>  }:
>  
> -buildPythonPackage rec {
> +buildPythonPackage (finalAttrs: {

I found this pattern being used elsewhere and seems to be better practice.
