From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] antigravity-hub: init at 2.12.2
Date: Mon, 25 May 2026 23:45:40 +0000
Message-ID: <524225.rc3300352631@nixpkgs.nixlore.dev>
In-Reply-To: <524225.patch.a89bc30a9c73@nixpkgs.nixlore.dev>
References: <524225@nixpkgs.nixlore.dev> <524225.patch.a89bc30a9c73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524225#discussion_r3300352631
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antigravity-hub/package.nix b/pkgs/by-name/an/antigravity-hub/package.nix
> @@ -0,0 +1,187 @@
> [...]
> +  pname = "antigravity-hub";
> +  version = "2.0.1";
> +
> +  src = fetchurl {
> +    inherit (source) url hash;
> +  };
> +
> +  sourceRoot = source.sourceRoot;

YOu need to set both `__structuredAttrs` and `strictDeps` for the CI to pass
```suggestion
  sourceRoot = source.sourceRoot;

  __structuredAttrs = true;
  strictDeps = true;
```
