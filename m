From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cups-brother-mfcl2710dw: init at 4.0.0-1
Date: Fri, 13 Feb 2026 14:55:10 +0000
Message-ID: <490014.rc2804627580@nixpkgs.nixlore.dev>
In-Reply-To: <490014.patch.4093ecd6c2ae@nixpkgs.nixlore.dev>
References: <490014@nixpkgs.nixlore.dev> <490014.patch.4093ecd6c2ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490014#discussion_r2804627580
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cups-brother-mfcl2710dw/package.nix b/pkgs/by-name/cu/cups-brother-mfcl2710dw/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +    gnugrep
> +    coreutils
> +    which
> +  ];
> +in
> +stdenv.mkDerivation {
> +  pname = "cups-brother-mfcl2710dw";
> +  inherit version;

```suggestion
  version = "4.0.0-1";
```

No need it to be in a let block.
