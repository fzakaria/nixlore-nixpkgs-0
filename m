From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud: build from source
Date: Fri, 21 Nov 2025 13:21:11 +0000
Message-ID: <442910.rc2549745530@nixpkgs.nixlore.dev>
In-Reply-To: <442910.patch.92e88666c246@nixpkgs.nixlore.dev>
References: <442910@nixpkgs.nixlore.dev> <442910.patch.92e88666c246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442910#discussion_r2549745530
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/documentation.nix b/pkgs/servers/nextcloud/documentation.nix
> @@ -0,0 +1,64 @@
> [...]
> +  name = "nextcloud-documentation";
> +
> +  src = fetchFromGitHub {
> +    inherit hash;
> +    owner = "nextcloud";
> +    repo = "documentation";
> +    rev = "refs/tags/v${version}";
> +    fetchSubmodules = true;

```suggestion
    owner = "nextcloud";
    repo = "documentation";
    tag = "v${version}";
    inherit hash;
```

There are not submodules in https://github.com/nextcloud/documentation
