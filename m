From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] maintainers: add jeyemwey; python3Packages.pysim: update; python3Packages.{pyosmocom,smpp-twisted3,cmd2_3}: init
Date: Mon, 26 Oct 2026 14:45:31 +0000
Message-ID: <579111.rc4378614204@nixpkgs.nixlore.dev>
In-Reply-To: <579111.patch.a4f7678f4a8c@nixpkgs.nixlore.dev>
References: <579111@nixpkgs.nixlore.dev> <579111.patch.a4f7678f4a8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579111#discussion_r4378614204
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysim/default.nix b/pkgs/development/python-modules/pysim/default.nix
> @@ -1,57 +1,69 @@
> [...]
> +  smpplib,
> +  termcolor,
>  }:
>  
>  buildPythonPackage {
>    pname = "pysim";
> -  version = "unstable-2023-08-13";
> +  version = "unstable-2026-10-09";

```nix
  version = "1.0-unstable-2026-10-09";
```

See https://github.com/osmocom/pysim/blob/master/setup.py#L5
