From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] funkwhale: init dependencies
Date: Mon, 20 Oct 2025 22:31:50 +0000
Message-ID: <453976.rc2446276277@nixpkgs.nixlore.dev>
In-Reply-To: <453976.patch.59f8e8560a81@nixpkgs.nixlore.dev>
References: <453976@nixpkgs.nixlore.dev> <453976.patch.59f8e8560a81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453976#discussion_r2446276277
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/liblistenbrainz/default.nix b/pkgs/development/python-modules/liblistenbrainz/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Simple ListenBrainz client library for Python";
> +    homepage = "https://github.com/metabrainz/liblistenbrainz";
> +    changelog = "https://github.com/metabrainz/liblistenbrainz/releases/tag/v${version}";

```suggestion
    changelog = "https://github.com/metabrainz/liblistenbrainz/releases/tag/${src.tag}";
```
