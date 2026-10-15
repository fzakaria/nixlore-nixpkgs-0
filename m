From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] programs/zsh: add zsh-ai natural language command generator
Date: Thu, 15 Oct 2026 22:19:14 +0000
Message-ID: <574117.rc4288849112@nixpkgs.nixlore.dev>
In-Reply-To: <574117.patch.25549d8d169a@nixpkgs.nixlore.dev>
References: <574117@nixpkgs.nixlore.dev> <574117.patch.25549d8d169a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574117#discussion_r4288849112
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zs/zsh-ai/package.nix b/pkgs/by-name/zs/zsh-ai/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Natural language shell command generator for Zsh using AI";
> +    homepage = "https://github.com/matheusml/zsh-ai";
> +    license = licenses.mit;
> +    platforms = platforms.all;
> +    maintainers = with maintainers; [ _2hexed ];

```suggestion
  meta = {
    description = "Natural language shell command generator for Zsh using AI";
    homepage = "https://github.com/matheusml/zsh-ai";
    license = lib.licenses.mit;
    platforms = lib.platforms.all;
    maintainers = with maintainers; [ _2hexed ];
```
