From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/music-assistant: document how to provide service credentials
Date: Fri, 25 Sep 2026 11:34:06 +0000
Message-ID: <564869.rc4104090504@nixpkgs.nixlore.dev>
In-Reply-To: <564869.rc4102715902@nixpkgs.nixlore.dev>
References: <564869@nixpkgs.nixlore.dev> <564869.rc4102715902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564869#discussion_r4104090504
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
> @@ -89,6 +91,22 @@ pythonPackages.buildPythonApplication (finalAttrs: {
> [...]
> +    nativeBuildInputs = [
> +      unzip
> +    ];
> +    postFetch = ''
> +      unzip "$downloadedFile" music_assistant/helpers/app_secrets.json -d "$out"
> +    '';
> +    hash = "sha256-cTH0b5kNanrpCekKyQJzKVuIR/fYbgf8RCHuDsT5aho=";
> +  };

https://github.com/orgs/music-assistant/discussions/6540 asked here
