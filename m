From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] angr-management: init at 9.2.154
Date: Wed, 07 Jan 2026 09:33:24 +0000
Message-ID: <477533.rc2667697867@nixpkgs.nixlore.dev>
In-Reply-To: <477533.patch.16b6ea334b61@nixpkgs.nixlore.dev>
References: <477533@nixpkgs.nixlore.dev> <477533.patch.16b6ea334b61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477533#discussion_r2667697867
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/angr-management/package.nix b/pkgs/by-name/an/angr-management/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +      ++ requests.optional-dependencies.socks
> +      ++ thefuzz.optional-dependencies.speedup
> +    );
> +
> +  pythonImportsCheck = [ "angrmanagement" ];
> +
> +  meta = {
> +    description = "The official angr GUI";

```suggestion
    description = "Graphical binary analysis tool powered by the angr binary analysis platform";
```
