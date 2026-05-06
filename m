From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polysh: init at 1.0.4
Date: Wed, 06 May 2026 19:45:14 +0000
Message-ID: <486570.rc3197028308@nixpkgs.nixlore.dev>
In-Reply-To: <486570.patch.495330d3dec4@nixpkgs.nixlore.dev>
References: <486570@nixpkgs.nixlore.dev> <486570.patch.495330d3dec4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486570#discussion_r3197028308
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polysh/package.nix b/pkgs/by-name/po/polysh/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  build-system = with python3Packages; [
> +    hatchling
> +  ];
> +
> +  meta = {
> +    description = "Remote shell multiplexer for executing commands on multiple hosts";
> +    homepage = "https://github.com/innogames/polysh";

```suggestion
    homepage = "https://github.com/innogames/polysh";
    changelog = "https://github.com/innogames/polysh/releases/tag/polysh-${finalAttrs.src.version}";
```
