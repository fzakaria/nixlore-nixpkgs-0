From: "HHR2020" <HHR2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-verge-rev: add prebuilt binary for darwin
Date: Tue, 16 Sep 2025 13:47:57 +0000
Message-ID: <443390.rc2352581206@nixpkgs.nixlore.dev>
In-Reply-To: <443390.patch.94a6c7a82de7@nixpkgs.nixlore.dev>
References: <443390@nixpkgs.nixlore.dev> <443390.patch.94a6c7a82de7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443390#discussion_r2352581206
X-GitHub-Login: HHR2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clash-verge-rev/package.nix b/pkgs/by-name/cl/clash-verge-rev/package.nix
> @@ -54,6 +49,34 @@ let
> [...]
> +    src = fetchFromGitHub {
> +      owner = "clash-verge-rev";
> +      repo = "clash-verge-rev";
> +      tag = "v${version}";
> +      hash = "sha256-HBWvk6bX0GjU/yvUejYgTQM8/IP5dYVrf30wNzgWv0s=";
> +    };
> +  };
> +  sources = {

```suggestion
  src-darwin = {
```
