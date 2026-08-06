From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] home-assistant: 2026.7.4 -> 2026.8.0
Date: Thu, 06 Aug 2026 13:02:55 +0000
Message-ID: <549606.rc3728986308@nixpkgs.nixlore.dev>
In-Reply-To: <549606.patch.917c16cd39a8@nixpkgs.nixlore.dev>
References: <549606@nixpkgs.nixlore.dev> <549606.patch.917c16cd39a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549606#discussion_r3728986308
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zha-quirks/default.nix b/pkgs/development/python-modules/zha-quirks/default.nix
> @@ -23,7 +23,7 @@ buildPythonPackage rec {
>      owner = "zigpy";
>      repo = "zha-device-handlers";
>      tag = version;
> -    hash = "sha256-FI0T8kxyZiZBrYd4yW8kpc44DZ6OthqEwxVJBf3ocEg=";
> +    hash = "sha256-CHyp+uU6keMHoNL+mj5NhrwF/oQH2fEvWv1alHBLMg8=";
>    };
>  
>    postPatch = ''

disabledTests and disabledTestPaths can be fully removed.
