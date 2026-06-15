From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.liger-kernel: init at 0.8.0
Date: Mon, 15 Jun 2026 13:40:43 +0000
Message-ID: <531922.rc3413900515@nixpkgs.nixlore.dev>
In-Reply-To: <531922.patch.a2808548304e@nixpkgs.nixlore.dev>
References: <531922@nixpkgs.nixlore.dev> <531922.patch.a2808548304e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531922#discussion_r3413900515
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/liger-kernel/default.nix b/pkgs/development/python-modules/liger-kernel/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  name = "liger-kernel";
> +  version = "0.8.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "linkedin";
> +    repo = name;
> +    tag = "v${version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
