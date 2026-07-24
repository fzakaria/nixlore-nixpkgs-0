From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] canoe: init at 0.5.1
Date: Fri, 24 Jul 2026 00:06:24 +0000
Message-ID: <540094.rc3642129233@nixpkgs.nixlore.dev>
In-Reply-To: <540094.patch.5d9cc333bd88@nixpkgs.nixlore.dev>
References: <540094@nixpkgs.nixlore.dev> <540094.patch.5d9cc333bd88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540094#discussion_r3642129233
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/canoe/package.nix b/pkgs/by-name/ca/canoe/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  postInstall = ''
> +    mkdir -p $out/share/wayland-sessions
> +    install ${sessionFile} $out/share/wayland-sessions/canoe.desktop
> +  '';
> +
> +  meta = {
> +    inherit description mainProgram;

```suggestion
    mainProgram = "canoe";
    description = "Stacking window manager for the River Wayland compositor, written in Rust";
```
