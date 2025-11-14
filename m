From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-smart-release: init at 0.21.8
Date: Fri, 14 Nov 2025 08:29:38 +0000
Message-ID: <461485.rc2526447521@nixpkgs.nixlore.dev>
In-Reply-To: <461485.patch.b929862fa034@nixpkgs.nixlore.dev>
References: <461485@nixpkgs.nixlore.dev> <461485.patch.b929862fa034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461485#discussion_r2526447521
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-smart-release/package.nix b/pkgs/by-name/ca/cargo-smart-release/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  ];
> +
> +  buildInputs = [ openssl ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Release complex cargo-workspaces automatically with changelog generation, used by `gitoxide";

```suggestion
    description = "Release complex cargo-workspaces automatically with changelog generation";
```
