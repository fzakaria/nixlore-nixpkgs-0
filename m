From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godsvg: init at 1.0-alpha14
Date: Sun, 26 Oct 2025 03:30:38 +0000
Message-ID: <455707.rc2463177650@nixpkgs.nixlore.dev>
In-Reply-To: <455707.patch.7472c4fcf6f3@nixpkgs.nixlore.dev>
References: <455707@nixpkgs.nixlore.dev> <455707.patch.7472c4fcf6f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455707#discussion_r2463177650
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/godsvg/package.nix b/pkgs/by-name/go/godsvg/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +  buildPhase =
> +    let
> +      # https://github.com/MewPurPur/GodSVG/blob/main/export_presets.cfg
> +      preset =
> +        {
> +          "x86_64-linux" = "Linux";
> +        }
> +        .${system};

```suggestion
        .${stdenv.hostPlatform.system};
```
