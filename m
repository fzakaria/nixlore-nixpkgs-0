From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fakecloud: init at 0.13.3, buildGithubBinary: init
Date: Thu, 07 May 2026 16:24:17 +0000
Message-ID: <517036.rc3203019089@nixpkgs.nixlore.dev>
In-Reply-To: <517036.patch.2c54662decf9@nixpkgs.nixlore.dev>
References: <517036@nixpkgs.nixlore.dev> <517036.patch.2c54662decf9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517036#discussion_r3203019089
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4260,6 +4260,8 @@ with pkgs;
>    openjdk = jdk;
>    openjdk_headless = jdk_headless;
>  
> +  buildGithubBinary = callPackage ../build-support/github-binary { };

```suggestion
  packagePrebuiltGithubBinary = callPackage ../build-support/github-binary { };
```
