From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockatrice: 3.0.0 -> 3.1.2
Date: Wed, 04 Nov 2026 15:22:12 +0000
Message-ID: <581857.rc4469451963@nixpkgs.nixlore.dev>
In-Reply-To: <581857.patch.999162441802@nixpkgs.nixlore.dev>
References: <581857@nixpkgs.nixlore.dev> <581857.patch.999162441802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581857#discussion_r4469451963
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cockatrice/package.nix b/pkgs/by-name/co/cockatrice/package.nix
> @@ -1,36 +1,33 @@
> [...]
>  }:
> -let
> -  protobuf = protobuf_21;
> -in
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "cockatrice";
> -  version = "2026-05-08-Release-3.0.0";
> +  version = "2026-10-25-Release-3.1.2";

```suggestion
  version = "3.1.2";
```

We shouldn't put tag name inside version https://repology.org/project/cockatrice/versions
