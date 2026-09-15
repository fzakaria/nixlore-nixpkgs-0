From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntpsec: init at 1.2.5
Date: Tue, 15 Sep 2026 20:41:50 +0000
Message-ID: <563253.rc4020018958@nixpkgs.nixlore.dev>
In-Reply-To: <563253.patch.a872dc50200d@nixpkgs.nixlore.dev>
References: <563253@nixpkgs.nixlore.dev> <563253.patch.a872dc50200d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563253#discussion_r4020018958
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nt/ntpsec/package.nix b/pkgs/by-name/nt/ntpsec/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +  fetchurl,
> +  asciidoctor,
> +  bison,
> +  directoryListingUpdater,
> +  iana-etc,
> +  libcap,
> +  libseccomp,
> +  m4,

```suggestion
```

already propagated by bison

https://github.com/NixOS/nixpkgs/blob/4c66635ceb0fc92946ddd287558cb3440c6d0e41/pkgs/by-name/bi/bison/package.nix#L38
