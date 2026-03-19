From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telemt: init at 3.3.15
Date: Thu, 19 Mar 2026 12:21:05 +0000
Message-ID: <501040.rc2959683141@nixpkgs.nixlore.dev>
In-Reply-To: <501040.patch.1a502d3da6e0@nixpkgs.nixlore.dev>
References: <501040@nixpkgs.nixlore.dev> <501040.patch.1a502d3da6e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501040#discussion_r2959683141
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/telemt/package.nix b/pkgs/by-name/te/telemt/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "telemt";
> +  version = "3.3.15";
> +
> +  src = fetchFromGitHub {
> +    owner = "telemt";
> +    repo = "telemt";
> +    rev = version;

```suggestion
    tag = version;
```
