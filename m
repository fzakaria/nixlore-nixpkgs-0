From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dragonflydb: 0.1.0 -> 1.34.2
Date: Fri, 17 Oct 2025 21:07:59 +0000
Message-ID: <452792.rc2441255713@nixpkgs.nixlore.dev>
In-Reply-To: <452792.patch.c3f511b9e678@nixpkgs.nixlore.dev>
References: <452792@nixpkgs.nixlore.dev> <452792.patch.c3f511b9e678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452792#discussion_r2441255713
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/dragonflydb/package.nix b/pkgs/by-name/dr/dragonflydb/package.nix
> @@ -1,109 +1,275 @@
> [...]
> +    hash = "sha256-68Hx3kIPgyMSdHCUpYr68Cw8V4Umtyd+4VLZc3zUb1s=";
> +  };
> +
> +  jsoncons-dragonfly = fetchFromGitHub {
> +    owner = "dragonflydb";
> +    repo = "jsoncons";
> +    tag = "Dragonfly.178";
> +    hash = "sha256-cxM95DFFo5z+eImgZzJw+ykaeSDtBF+hw5qo6gnL53s=";

`Dragonfly.178` is a branch, not a tag, so this doesn't work.

```suggestion
    rev = "990b0a2077a50a62a486eac2647f0411e65b3bbe";
    hash = "sha256-cxM95DFFo5z+eImgZzJw+ykaeSDtBF+hw5qo6gnL53s=";
```
