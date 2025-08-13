From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yffi: init at 0.24.0
Date: Wed, 13 Aug 2025 08:41:29 +0000
Message-ID: <433309.rc2272535626@nixpkgs.nixlore.dev>
In-Reply-To: <433309.patch.8ba1a8c882f4@nixpkgs.nixlore.dev>
References: <433309@nixpkgs.nixlore.dev> <433309.patch.8ba1a8c882f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433309#discussion_r2272535626
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yf/yffi/package.nix b/pkgs/by-name/yf/yffi/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  meta = {
> +    description = "C foreign function interface for Yrs";
> +    homepage = "https://github.com/y-crdt/y-crdt/tree/main/yffi";
> +    downloadPage = "https://github.com/y-crdt/y-crdt/tags";
> +    changelog = "https://github.com/y-crdt/y-crdt/releases/tag/${finalAttrs.src.tag}";
> +    license = lib.licenses.mit;
> +    teams = lib.teams.ngi;

```suggestion
    teams = [ lib.teams.ngi ];
```
