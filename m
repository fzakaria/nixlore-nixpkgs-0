From: "idkdontaskm3" <idkdontaskm3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] niri-sidebar: init at 0.4.0
Date: Wed, 26 Aug 2026 03:31:18 +0000
Message-ID: <556573.rc3859418617@nixpkgs.nixlore.dev>
In-Reply-To: <556573.patch.be7136282d3d@nixpkgs.nixlore.dev>
References: <556573@nixpkgs.nixlore.dev> <556573.patch.be7136282d3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556573#discussion_r3859418617
X-GitHub-Login: idkdontaskm3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/niri-sidebar/package.nix b/pkgs/by-name/ni/niri-sidebar/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  cargoHash = "sha256-zZlfwAxWE1ZZy6k7QoBOamCGigGShd89sD27vfvgR00=";
> +
> +  meta = with lib; {
> +    description = "Lightweight, external sidebar manager for the Niri window manager";
> +    homepage = "https://github.com/Vigintillionn/niri-sidebar";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ fin444 ];

and here as well :3
```suggestion
    maintainers = with liib.maintainers; [ fin444 ];
```
