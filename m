From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] x{init,input,wd,kbcomp}: migrate to pkgs/by-name && xorg.{libXtrap,xtrap}: drop
Date: Fri, 09 Jan 2026 23:43:27 +0000
Message-ID: <470439.rc2677954445@nixpkgs.nixlore.dev>
In-Reply-To: <470439.patch.8d84a60eb7c4@nixpkgs.nixlore.dev>
References: <470439@nixpkgs.nixlore.dev> <470439.patch.8d84a60eb7c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470439#discussion_r2677954445
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xi/xinput/package.nix b/pkgs/by-name/xi/xinput/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  version = "1.6.4";
> +
> +  src = fetchFromGitLab {
> +    domain = "gitlab.freedesktop.org";
> +    group = "xorg";
> +    owner = "app";
> +    repo = finalAttrs.pname;
> +    tag = "${finalAttrs.pname}-${finalAttrs.version}";

```suggestion
    repo = "xinput";
    tag = "xinput-${finalAttrs.version}";
```
