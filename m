From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] betterleaks: init at 1.1.1
Date: Tue, 17 Mar 2026 23:42:17 +0000
Message-ID: <500863.rc2950095185@nixpkgs.nixlore.dev>
In-Reply-To: <500863.patch.101bc3041979@nixpkgs.nixlore.dev>
References: <500863@nixpkgs.nixlore.dev> <500863.patch.101bc3041979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500863#discussion_r2950095185
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/betterleaks/package.nix b/pkgs/by-name/be/betterleaks/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    "-X=github.com/betterleaks/betterleaks/version.Version=${version}"
> +  ];
> +
> +  nativeBuildInputs = [
> +    versionCheckHook
> +  ];
> +
> +  nativeCheckInputs = [ git ];

```suggestion
  nativeCheckInputs = [ gitMinimal ];
```
