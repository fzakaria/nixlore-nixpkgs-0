From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/76] home-assistant: 2026.3.4 -> 2026.4.0
Date: Tue, 31 Mar 2026 20:54:15 +0000
Message-ID: <504899.rc3018351870@nixpkgs.nixlore.dev>
In-Reply-To: <504899.patch.fdefdc9e4684@nixpkgs.nixlore.dev>
References: <504899@nixpkgs.nixlore.dev> <504899.patch.fdefdc9e4684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504899#discussion_r3018351870
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zha-quirks/default.nix b/pkgs/development/python-modules/zha-quirks/default.nix
> @@ -22,7 +22,7 @@ buildPythonPackage rec {
>      owner = "zigpy";
>      repo = "zha-device-handlers";
>      tag = version;
> -    hash = "sha256-u57Bv3oK0yAQLijlEG18brCfJXZghaA9OhbcGJ+GtCk=";
> +    hash = "sha256-IN/p61HvhhwV8ZIubbxjzfDm0VLMM2zvORx1NOK/oMY=";
>    };
>  
>    postPatch = ''

We should update meta.homepage to https://github.com/zigpy/zha-device-handlers/
