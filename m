From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xscreenruler: init at 1.0.2
Date: Fri, 22 Aug 2025 13:01:42 +0000
Message-ID: <435874.rc2293674339@nixpkgs.nixlore.dev>
In-Reply-To: <435874.patch.55024503f61c@nixpkgs.nixlore.dev>
References: <435874@nixpkgs.nixlore.dev> <435874.patch.55024503f61c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435874#discussion_r2293674339
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xs/xscreenruler/package.nix b/pkgs/by-name/xs/xscreenruler/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  postFixup = ''
> +    wrapProgram $out/bin/xscreenruler \
> +      --prefix PATH : ${lib.makeBinPath [ xorg.xsetroot ]}
> +  '';
> +
> +  meta = with lib; {
> +    description = "Simple screen ruler for x11. Only xlib in dependencies!";

```suggestion
    description = "Simple screen ruler using xlib";
```
