From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protobuf-language-server: init at 0.1.1
Date: Wed, 06 Aug 2025 03:30:17 +0000
Message-ID: <430739.rc2255777589@nixpkgs.nixlore.dev>
In-Reply-To: <430739.patch.c9c9027c71e0@nixpkgs.nixlore.dev>
References: <430739@nixpkgs.nixlore.dev> <430739.patch.c9c9027c71e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430739#discussion_r2255777589
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protobuf-language-server/package.nix b/pkgs/by-name/pr/protobuf-language-server/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +buildGoModule (finalAttrs: {
> +  pname = "protobuf-language-server";
> +  version = "0.1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "lasorda";
> +    repo = "protobuf-language-server";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
missed that one
