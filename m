From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchFromTangled: init
Date: Tue, 18 Aug 2026 13:10:32 +0000
Message-ID: <551110.rc3804337410@nixpkgs.nixlore.dev>
In-Reply-To: <551110.patch.585f28f4dd72@nixpkgs.nixlore.dev>
References: <551110@nixpkgs.nixlore.dev> <551110.patch.585f28f4dd72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551110#discussion_r3804337410
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchtangled/default.nix b/pkgs/build-support/fetchtangled/default.nix
> @@ -0,0 +1,159 @@
> [...]
> +    );
> +
> +    baseUrl = "https://${domain}/${did}";
> +
> +    newMeta =
> +      meta
> +      // {
> +        homepage = meta.homepage or baseUrl;

```suggestion
        homepage = meta.homepage or baseUrl;
        # identifiers = { TODO } // meta.identifiers or { };
```
