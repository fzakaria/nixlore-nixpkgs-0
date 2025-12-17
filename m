From: "koibtw" <koibtw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gh-nippou: init at 4.2.42
Date: Wed, 17 Dec 2025 20:09:28 +0000
Message-ID: <471785.rc2628484738@nixpkgs.nixlore.dev>
In-Reply-To: <471785.patch.bd337f2afa23@nixpkgs.nixlore.dev>
References: <471785@nixpkgs.nixlore.dev> <471785.patch.bd337f2afa23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471785#discussion_r2628484738
X-GitHub-Login: koibtw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/gh-nippou/package.nix b/pkgs/by-name/gh/gh-nippou/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  vendorHash = "sha256-Bi79YKQGfmaDXGslG1kdtT+iBOEVh96LooT8id3G8e4=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X github.com/masutaka/github-nippou/v4/cmd.version=${version}"
> +  ];
> +

```suggestion

  passthru.updateScript = nix-update-script { };

```
