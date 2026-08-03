From: "air5551" <air5551@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: netbird-ui
Date: Mon, 03 Aug 2026 05:45:06 +0000
Message-ID: <547976.c5162752387@nixpkgs.nixlore.dev>
In-Reply-To: <547976@nixpkgs.nixlore.dev>
References: <547976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/547976#issuecomment-5162752387
X-GitHub-Login: air5551
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> disabledModules = [ "services/networking/netbird.nix" ];
> imports = [
>   "${inputs.nixpkgs-unstable}/nixos/modules/services/networking/netbird.nix"

That^ Part had to be put in the modules part of flake.nix for me

https://github.com/user-attachments/assets/e6db1241-555e-442f-bc05-8d10d2929b45

This might be useful for anyone reading though this issue

I will close once this has been pushed to stable, also is there a PR with the fix or no?
