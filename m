From: "mosra" <mosra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] magnum: init magnum graphics engine and plugins
Date: Thu, 05 Nov 2026 21:20:02 +0000
Message-ID: <583190.rc4486203972@nixpkgs.nixlore.dev>
In-Reply-To: <583190.patch.8f92a5b17173@nixpkgs.nixlore.dev>
References: <583190@nixpkgs.nixlore.dev> <583190.patch.8f92a5b17173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583190#discussion_r4486203972
X-GitHub-Login: mosra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/magnum-plugins/package.nix b/pkgs/by-name/ma/magnum-plugins/package.nix
> @@ -0,0 +1,187 @@
> [...]
> +  disabledTests = [
> +    "AssimpImporter"
> +    "Faad2AudioImporter"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Plugins for the Magnum C++11 graphics engine";
> +    homepage = "https://github.com/msora/magnum-plugins";

```suggestion
    homepage = "https://github.com/mosra/magnum-plugins";
```

:D
