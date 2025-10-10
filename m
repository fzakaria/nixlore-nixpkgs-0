From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libvfn: init at 5.1.0
Date: Fri, 10 Oct 2025 18:38:04 +0000
Message-ID: <433639.rc2421656245@nixpkgs.nixlore.dev>
In-Reply-To: <433639.patch.44d00e69a952@nixpkgs.nixlore.dev>
References: <433639@nixpkgs.nixlore.dev> <433639.patch.44d00e69a952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433639#discussion_r2421656245
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libvfn/package.nix b/pkgs/by-name/li/libvfn/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  '';
> +
> +  mesonFlags = [
> +    (lib.mesonEnable "docs" false)
> +    (lib.mesonEnable "libnvme" false)
> +    (lib.mesonBool "profiling" false)
> +  ];
> +

```suggestion

  passthru.updateScript = nix-update-script { };

```
