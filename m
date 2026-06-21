From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] byterover-cli: init at 3.16.1
Date: Sun, 21 Jun 2026 04:35:45 +0000
Message-ID: <533625.rc3447911368@nixpkgs.nixlore.dev>
In-Reply-To: <533625.patch.05e303e5c0b0@nixpkgs.nixlore.dev>
References: <533625@nixpkgs.nixlore.dev> <533625.patch.05e303e5c0b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533625#discussion_r3447911368
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/by/byterover-cli/package.nix b/pkgs/by-name/by/byterover-cli/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    x86_64-linux = "sha256-V3EVPa6XGqFFJ5FtI486lwtbAKULVHwZw1Tz+oRbRu4=";
> +    aarch64-linux = "sha256-uStXYNsSgGG2QRy8QwIIU83XWVaNiL5KanZVMeZAgW4=";
> +  };
> +  archSuffix = builtins.getAttr stdenv.hostPlatform.system archMap;
> +in
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "byterover-cli";
> +  inherit version;

```suggestion
  version = "3.16.1";
  commit = "1f4609c";
```
