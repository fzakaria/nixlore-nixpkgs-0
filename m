From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] azure-cli: 2.75.0 -> 2.77.0
Date: Wed, 03 Sep 2025 10:24:19 +0000
Message-ID: <439522.rc2318523831@nixpkgs.nixlore.dev>
In-Reply-To: <439522.rc2317907290@nixpkgs.nixlore.dev>
References: <439522@nixpkgs.nixlore.dev> <439522.rc2317907290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439522#discussion_r2318523831
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/azure-cli/package.nix b/pkgs/by-name/az/azure-cli/package.nix
> @@ -138,6 +139,37 @@ let
>          done
>        '';
>    };
> +
> +  azure-mgmt-resource-all = py.pkgs.buildPythonPackage {

I'm not sure if it makes sense as a general package, but maybe it does? There is likely a cleaner solution that this somewhere.

I'll add a comment at least.
