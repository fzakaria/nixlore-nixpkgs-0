From: "sotormd" <sotormd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inngest: init at 1.34.0
Date: Mon, 11 May 2026 05:21:43 +0000
Message-ID: <513849.rc3216508127@nixpkgs.nixlore.dev>
In-Reply-To: <513849.patch.3eef782bfb4a@nixpkgs.nixlore.dev>
References: <513849@nixpkgs.nixlore.dev> <513849.patch.3eef782bfb4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513849#discussion_r3216508127
X-GitHub-Login: sotormd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inngest/package.nix b/pkgs/by-name/in/inngest/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +    "-s"
> +    "-w"
> +    "-X github.com/inngest/inngest/pkg/inngest/version.Version=${version}"
> +  ];
> +
> +  env.CGO_ENABLED = 0;
> +
> +  subPackages = [ "cmd/" ];

```suggestion
  subPackages = [ "cmd" ];
```
(nitpick) remove trailing `/`
