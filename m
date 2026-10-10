From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-26.05] codechecker: 6.28.0 -> 6.28.3
Date: Sat, 10 Oct 2026 19:02:00 +0000
Message-ID: <572554.rc4238834229@nixpkgs.nixlore.dev>
In-Reply-To: <572554.patch.e94bdf7ebda3@nixpkgs.nixlore.dev>
References: <572554@nixpkgs.nixlore.dev> <572554.patch.e94bdf7ebda3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572554#discussion_r4238834229
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codechecker/package.nix b/pkgs/by-name/co/codechecker/package.nix
> @@ -14,15 +14,15 @@
> [...]
>    strictDeps = true;
>    __structuredAttrs = true;
>  
>    src = fetchPypi {
>      inherit pname version;
> -    hash = "sha256-wxV+/hzsk7RrzWTXNz5HyweYdFFI1upNS508QRPCefo=";
> +    hash = "sha256-fEAKmvNUHNsa9p2zoHfgoVO+9qGLebvry03PAm3QgTA=";
>    };

Add these lines to change lxml-stubs to types-lxml

```
  patches = [
    (fetchpatch {
      url = "https://github.com/Ericsson/codechecker/commit/4d3dbc7e8248c4b1ddaa3885c26521458712de55.patch";
      hash = "sha256-wWXEzsYaBtP3N+63k6QAkZVHCMM1qhmrUv2QPyM4Xfo=";
    })
  ];
```
