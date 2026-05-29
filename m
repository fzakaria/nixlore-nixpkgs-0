From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] silo: init at 2026-06-18T00-00-00Z
Date: Fri, 29 May 2026 20:18:40 +0000
Message-ID: <525650.rc3326716750@nixpkgs.nixlore.dev>
In-Reply-To: <525650.patch.cc1c0d218984@nixpkgs.nixlore.dev>
References: <525650@nixpkgs.nixlore.dev> <525650.patch.cc1c0d218984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525650#discussion_r3326716750
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/silo/package.nix b/pkgs/by-name/si/silo/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +
> +  pname = "silo";
> +  version = "2026-04-17T00-00-00Z";
> +
> +  src = fetchFromGitHub {
> +    owner = "pgsty";
> +    repo = "minio";
> +    rev = "RELEASE.${version}";

```suggestion
    tag = "RELEASE.${version}";
```
