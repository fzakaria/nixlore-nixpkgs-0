From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hof: fix build with Go 1.26
Date: Mon, 04 May 2026 13:35:00 +0000
Message-ID: <516424.rc3181909452@nixpkgs.nixlore.dev>
In-Reply-To: <516424.patch.557b6ece8b23@nixpkgs.nixlore.dev>
References: <516424@nixpkgs.nixlore.dev> <516424.patch.557b6ece8b23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516424#discussion_r3181909452
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/hof/package.nix b/pkgs/by-name/ho/hof/package.nix
> @@ -17,6 +17,8 @@ buildGoModule (finalAttrs: {
>      hash = "sha256-okc11mXqB/PaXd0vsRuIIL70qWSFprvsZJtE6PvCaIg=";
>    };
>  
> +  patches = [ ./go-testdeps-modulepath.patch ];

```suggestion
  patches = [
    # https://github.com/hofstadter-io/hof/pull/411
    ./go-testdeps-modulepath.patch
  ];
```
