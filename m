From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nirius: init at 0.4.3
Date: Wed, 20 Aug 2025 04:55:15 +0000
Message-ID: <435170.rc2286979096@nixpkgs.nixlore.dev>
In-Reply-To: <435170.patch.21d9c45bbba5@nixpkgs.nixlore.dev>
References: <435170@nixpkgs.nixlore.dev> <435170.patch.21d9c45bbba5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435170#discussion_r2286979096
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nirius/package.nix b/pkgs/by-name/ni/nirius/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  cargoHash = "sha256-8Io3edeWvgb7LXEmXG2l2ESTLBeltHliyG8dD71j2K0=";
> +
> +  meta = with lib; {
> +    description = "Utility commands for the niri wayland compositor";
> +    mainProgram = "nirius";
> +    homepage = "https://git.sr.ht/~tsdh/nirius";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ tylerjl ];

```suggestion
  meta = {
    description = "Utility commands for the niri wayland compositor";
    mainProgram = "nirius";
    homepage = "https://git.sr.ht/~tsdh/nirius";
    license = lib.licenses.gpl3Plus;
    maintainers = with lib.maintainers; [ tylerjl ];
```
with lib; is outdate
