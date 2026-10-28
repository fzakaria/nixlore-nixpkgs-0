From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] isabelle: 2025-2 -> 2026
Date: Wed, 28 Oct 2026 10:35:59 +0000
Message-ID: <579996.rc4399526763@nixpkgs.nixlore.dev>
In-Reply-To: <579996.patch.9eaff3b9b33c@nixpkgs.nixlore.dev>
References: <579996@nixpkgs.nixlore.dev> <579996.patch.9eaff3b9b33c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579996#discussion_r4399526763
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
> @@ -49,104 +45,48 @@ let
> [...]
> -        hash = "sha256-ogpQe8fBJw2L6WqfP77AY0U4d4nS3CxNPfYmDUe/szw=";
> +        hash = "sha256-hYyZWzIhazh2vzlcO+hDFH0fHu5AS8bJWNdTTuM15I0=";
>        }
>      else
>        fetchurl {
>          url = "https://isabelle.in.tum.de/website-${finalAttrs.dirname}/dist/${finalAttrs.dirname}_linux_arm.tar.gz";
> -        hash = "sha256-ZQqWabSgh2da+zQpTYLe0vBwTUfVgN2e1FzdyfF2S90=";
> +        hash = lib.fakeHash;

```suggestion
        hash = "sha256-S3nMRIvHdrhYmKBa+LHLDiJSDIGNcvtcCtpTsqosd5g=";
```
