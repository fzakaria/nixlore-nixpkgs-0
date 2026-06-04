From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dix: 1.4.2 -> 2.0.0
Date: Thu, 04 Jun 2026 23:07:55 +0000
Message-ID: <528159.rc3359396664@nixpkgs.nixlore.dev>
In-Reply-To: <528159.patch.0a562239474c@nixpkgs.nixlore.dev>
References: <528159@nixpkgs.nixlore.dev> <528159.patch.0a562239474c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528159#discussion_r3359396664
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dix/package.nix b/pkgs/by-name/di/dix/package.nix
> @@ -7,18 +7,18 @@
> [...]
>    pname = "dix";
> -  version = "1.4.2";
> +  version = "2.0.0";
>  
>    __structuredAttrs = true;
>  
>    src = fetchFromGitHub {
>      owner = "faukah";

```suggestion
    owner = "manic-systems";
```

We've moved the repo.
