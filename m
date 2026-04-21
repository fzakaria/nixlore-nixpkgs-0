From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kloak: init at 0.7.8-1
Date: Tue, 21 Apr 2026 00:57:02 +0000
Message-ID: <507060.rc3114441467@nixpkgs.nixlore.dev>
In-Reply-To: <507060.patch.3460741a4c5f@nixpkgs.nixlore.dev>
References: <507060@nixpkgs.nixlore.dev> <507060.patch.3460741a4c5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507060#discussion_r3114441467
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kl/kloak/package.nix b/pkgs/by-name/kl/kloak/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +    libinput
> +    wayland
> +    libxkbcommon
> +  ];
> +
> +  patches = [
> +    # patch kloak for wlroots environments that error on 0 dimension without anchors
> +    # upstream issue: https://github.com/Whonix/kloak/issues/13

```suggestion
    # https://github.com/Whonix/kloak/pull/14
```
unmerged PRs must be vendored
