From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntpsec: init at 1.2.5
Date: Tue, 15 Sep 2026 14:11:53 +0000
Message-ID: <563253.rc4016544234@nixpkgs.nixlore.dev>
In-Reply-To: <563253.patch.a872dc50200d@nixpkgs.nixlore.dev>
References: <563253@nixpkgs.nixlore.dev> <563253.patch.a872dc50200d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563253#discussion_r4016544234
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nt/ntpsec/package.nix b/pkgs/by-name/nt/ntpsec/package.nix
> @@ -0,0 +1,120 @@
> [...]
> +  __structuredAttrs = true;
> +  strictDeps = true;
> +
> +  src = fetchurl {
> +    url = "https://ftp.ntpsec.org/pub/releases/ntpsec-${finalAttrs.version}.tar.gz";
> +    hash = "sha256-b7GRzdr2B+d1Sx9pFaGmHcQBiz5O7z0v+s7JYcloKUk=";
> +  };
> +

```suggestion

  outputs = [
    "doc"
    "man"
    "out"
  ];

```
