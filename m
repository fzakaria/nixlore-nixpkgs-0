From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.bandcamp-async-api: init at 0.2.2
Date: Sat, 11 Jul 2026 23:16:53 +0000
Message-ID: <540088.rc3565211827@nixpkgs.nixlore.dev>
In-Reply-To: <540088.patch.ba5d1c384d8c@nixpkgs.nixlore.dev>
References: <540088@nixpkgs.nixlore.dev> <540088.patch.ba5d1c384d8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540088#discussion_r3565211827
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bandcamp-async-api/default.nix b/pkgs/development/python-modules/bandcamp-async-api/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    pytestCheckHook
> +  ];
> +
> +  meta = {
> +    description = "Modern, asynchronous Python client for the Bandcamp API";
> +    homepage = "https://github.com/ALERTua/bandcamp_async_api";
> +    # https://github.com/ALERTua/bandcamp_async_api/issues/34
> +    license = lib.licenses.unfree;

I assume because of the licensing (or rather the lack of) you opted to keep https://github.com/NixOS/nixpkgs/blob/0917fdd5f2cceacad8066bad944ca51388bfc39c/pkgs/by-name/mu/music-assistant/package.nix#L225 right? If that's the case, consider this approved from a `music-assistant` standpoint.
