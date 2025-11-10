From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] defold: init at 1.14.2
Date: Mon, 10 Nov 2025 04:24:48 +0000
Message-ID: <459070.rc2508670998@nixpkgs.nixlore.dev>
In-Reply-To: <459070.patch.af7cd7ce1552@nixpkgs.nixlore.dev>
References: <459070@nixpkgs.nixlore.dev> <459070.patch.af7cd7ce1552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459070#discussion_r2508670998
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20251110042448.Bksn-Jc6O-p9PUS-cWMKcwpFF2T47OoH4HdMKJk4aN4@z>

> diff --git a/pkgs/by-name/de/defold/package.nix b/pkgs/by-name/de/defold/package.nix
> @@ -0,0 +1,162 @@
> [...]
> +
> +  meta = {
> +    description = "Game engine for high-performance cross-platform games";
> +    homepage = "https://www.defold.com";
> +    license = lib.licenses.free;
> +    longDescription = ''
> +      Defold is a completely free to use game engine for development of desktop, mobile, console and web games.
> +    '';

```suggestion
    longDescription = ''
      Defold is a completely free to use game engine for development
      of desktop, mobile, console and web games.
    '';
    homepage = "https://www.defold.com";
    license = lib.licenses.free;
```

cleanup
