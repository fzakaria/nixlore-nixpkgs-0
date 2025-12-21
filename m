From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] agevault: init at 1.1.1
Date: Sun, 21 Dec 2025 08:59:34 +0000
Message-ID: <459756.rc2637690857@nixpkgs.nixlore.dev>
In-Reply-To: <459756.patch.8ef90395ab64@nixpkgs.nixlore.dev>
References: <459756@nixpkgs.nixlore.dev> <459756.patch.8ef90395ab64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459756#discussion_r2637690857
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ag/agevault/package.nix b/pkgs/by-name/ag/agevault/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  };
> +
> +  unpackPhase = "true";
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    tar -xzf $src -C $out/bin
> +    chmod +x $out/bin/agevault
> +  '';

```suggestion
```

since the executable already has the correct name, no need to rename it either
