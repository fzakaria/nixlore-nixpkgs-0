From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ssh-agent-switcher: init at 1.0.1 (plus shtk: init shtk at 1.7)
Date: Wed, 11 Feb 2026 16:09:04 +0000
Message-ID: <487983.rc2794143015@nixpkgs.nixlore.dev>
In-Reply-To: <487983.patch.1388b527dcaa@nixpkgs.nixlore.dev>
References: <487983@nixpkgs.nixlore.dev> <487983.patch.1388b527dcaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487983#discussion_r2794143015
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shtk/package.nix b/pkgs/by-name/sh/shtk/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +    license = lib.licenses.bsd3;
> +    maintainers = [ lib.maintainers.jmmv ];
> +    platforms = lib.platforms.unix;
> +    mainProgram = "shtk";
> +    outputsToInstall = [
> +      "out"
> +      "man"
> +    ];

```suggestion
```
that is done when man pages are enabled
