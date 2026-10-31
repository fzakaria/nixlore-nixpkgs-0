From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nuclear: 0.6.48 -> 1.39.1
Date: Sat, 31 Oct 2026 21:04:18 +0000
Message-ID: <522744.rc4433286589@nixpkgs.nixlore.dev>
In-Reply-To: <522744.patch.09a308317aa9@nixpkgs.nixlore.dev>
References: <522744@nixpkgs.nixlore.dev> <522744.patch.09a308317aa9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522744#discussion_r4433286589
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/nuclear/package.nix b/pkgs/by-name/nu/nuclear/package.nix
> @@ -1,33 +1,103 @@
> [...]
> +    ];
> +
> +    passthru.updateScript = nix-update-script { };
> +
> +    meta = {
> +      description = "Streaming music player that finds free music for you";
> +      homepage = "https://nuclear.js.org/";
> +      license = lib.licenses.agpl3Plus;

```suggestion
      license = lib.licenses.agpl3Only;
```
https://github.com/nukeop/nuclear/blob/master/package.json#L49
