From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprlax: init at 1.3.2
Date: Tue, 30 Sep 2025 14:13:52 +0000
Message-ID: <447482.rc2391685396@nixpkgs.nixlore.dev>
In-Reply-To: <447482.patch.e4d4cfae705c@nixpkgs.nixlore.dev>
References: <447482@nixpkgs.nixlore.dev> <447482.patch.e4d4cfae705c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447482#discussion_r2391685396
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprlax/package.nix b/pkgs/by-name/hy/hyprlax/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  pname = "hyprlax";
> +  version = "1.3.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "sandwichfarm";
> +    repo = "hyprlax";
> +    rev = "v${version}";
> +    sha256 = "sha256-NoXoYxrQREL8eTN7vdEDzkoUwJxw3c+ujmDAA4dXgiM=";

```suggestion
    tag = "v${version}";
    hash = "sha256-NoXoYxrQREL8eTN7vdEDzkoUwJxw3c+ujmDAA4dXgiM=";
```
