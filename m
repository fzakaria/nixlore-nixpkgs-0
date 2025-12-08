From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] niri-taskbar: init at 0.4.0+niri.25.11
Date: Mon, 08 Dec 2025 18:14:03 +0000
Message-ID: <465614.rc2599629291@nixpkgs.nixlore.dev>
In-Reply-To: <465614.patch.603994374b2d@nixpkgs.nixlore.dev>
References: <465614@nixpkgs.nixlore.dev> <465614.patch.603994374b2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465614#discussion_r2599629291
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/niri-taskbar/package.nix b/pkgs/by-name/ni/niri-taskbar/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  ];
> +
> +  meta = {
> +    description = "A taskbar for the niri compositor";
> +    homepage = "https://github.com/lawngnome/niri-taskbar";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ luochen1990 ];
> +    mainProgram = "niri-taskbar";

```suggestion
```
One last thing, the package doesn't actually provide any executables.
