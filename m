From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkdns-vanity: init at 1.1.0
Date: Thu, 21 May 2026 02:23:14 +0000
Message-ID: <471617.rc3278274196@nixpkgs.nixlore.dev>
In-Reply-To: <471617.patch.3aab76557c5c@nixpkgs.nixlore.dev>
References: <471617@nixpkgs.nixlore.dev> <471617.patch.3aab76557c5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471617#discussion_r3278274196
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pk/pkdns-vanity/package.nix b/pkgs/by-name/pk/pkdns-vanity/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-hocnLCzWN8srQcO3BMNkd2lt0m54Qe7sqAhUxVZlz1k=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +  ];

`-s` implies `-w` http://tip.golang.org/doc/go1.22#linker

```suggestion
  ldflags = [
    "-s"
  ];
```
