From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gradient: init at 2.0.0, gradient-cli: init at 2.0.0, nixos/gradient: init module
Date: Mon, 05 Oct 2026 20:39:16 +0000
Message-ID: <506976.rc4188534773@nixpkgs.nixlore.dev>
In-Reply-To: <506976.patch.ba52e85bdd8f@nixpkgs.nixlore.dev>
References: <506976@nixpkgs.nixlore.dev> <506976.patch.ba52e85bdd8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506976#discussion_r4188534773
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gradient/package.nix b/pkgs/by-name/gr/gradient/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +  ];
> +
> +  passthru.tests = { inherit (nixosTests) gradient; };
> +
> +  meta = {
> +    description = "Nix-based continuous integration system for teams";
> +    homepage = "https://github.com/wavelens/gradient";
> +    changelog = "https://github.com/wavelens/gradient/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/wavelens/gradient/releases/tag/${finalAttrs.src.tag}";
```
