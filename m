From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] claude-desktop: init at 4.4212.0
Date: Sat, 10 Oct 2026 21:56:56 +0000
Message-ID: <537215.rc4239344998@nixpkgs.nixlore.dev>
In-Reply-To: <537215.patch.91ae3c7a1f3b@nixpkgs.nixlore.dev>
References: <537215@nixpkgs.nixlore.dev> <537215.patch.91ae3c7a1f3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537215#discussion_r4239344998
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/claude-desktop/package.nix b/pkgs/by-name/cl/claude-desktop/package.nix
> @@ -0,0 +1,339 @@
> [...]
> +        git
> +        openssh
> +        procps
> +      ];
> +
> +    extraBuildCommands = ''
> +      ### ${fwPrefix} firmware (the app picks the name from process.arch)
> +      mkdir -p "$out/usr/share/${fwPrefix}"

```suggestion
      ### $fwPrefix firmware (the app picks the name from process.arch)
      mkdir -p "$out/usr/share/${fwPrefix}"
```
