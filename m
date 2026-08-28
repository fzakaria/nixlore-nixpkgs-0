From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] visidata: 3.3 -> 3.4
Date: Fri, 28 Aug 2026 07:29:48 +0000
Message-ID: <556896.rc3878737919@nixpkgs.nixlore.dev>
In-Reply-To: <556896.r5048626540@nixpkgs.nixlore.dev>
References: <556896@nixpkgs.nixlore.dev> <556896.r5048626540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556896#discussion_r3878737919
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/visidata/package.nix b/pkgs/by-name/vi/visidata/package.nix
> @@ -98,7 +99,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
>      runHook preCheck
>  
>      # disable some tests which require access to the network
> -    rm -f tests/load-http.vd            # http
> +    rm -f tests/load-http-flaky.vd            # http
>      rm -f tests/graph-cursor-nosave.vd  # http
>      rm -f tests/messenger-nosave.vd     # dns

```suggestion
    rm tests/messenger-nosave.vd     # dns
```
