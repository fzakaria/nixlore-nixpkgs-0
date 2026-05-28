From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meandmyshadow: init at 0-unstable-2024-12-12
Date: Thu, 28 May 2026 15:33:52 +0000
Message-ID: <525227.rc3318926877@nixpkgs.nixlore.dev>
In-Reply-To: <525227.patch.d6881f949403@nixpkgs.nixlore.dev>
References: <525227@nixpkgs.nixlore.dev> <525227.patch.d6881f949403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525227#discussion_r3318926877
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meandmyshadow/package.nix b/pkgs/by-name/me/meandmyshadow/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +  lua5_3,
> +  libx11,
> +  makeWrapper,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "meandmyshadow";
> +  version = "0-unstable-2024-12-12";

since the project did use tags for versioning (https://github.com/acmepjz/meandmyshadow/tags), use the latest numbered one in the version string
```suggestion
  version = "0.5a-unstable-2024-12-12";
```
