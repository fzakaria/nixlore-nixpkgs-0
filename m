From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fcitx5-areca: init at 4.0.3
Date: Sun, 30 Aug 2026 18:09:25 +0000
Message-ID: <555032.rc3890135115@nixpkgs.nixlore.dev>
In-Reply-To: <555032.patch.215e0e5b7a66@nixpkgs.nixlore.dev>
References: <555032@nixpkgs.nixlore.dev> <555032.patch.215e0e5b7a66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555032#discussion_r3890135115
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fc/fcitx5-areca/package.nix b/pkgs/by-name/fc/fcitx5-areca/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  ];
> +
> +  doCheck = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A Vietnamese input method addon for Fcitx5";

```suggestion
    description = "Vietnamese input method addon for Fcitx5";
```
