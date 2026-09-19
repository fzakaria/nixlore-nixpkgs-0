From: "notklea" <notklea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noweb: 2.13 -> unstable-2026-04-19
Date: Sat, 19 Sep 2026 18:53:33 +0000
Message-ID: <520765.rc4054296195@nixpkgs.nixlore.dev>
In-Reply-To: <520765.patch.7320379406b3@nixpkgs.nixlore.dev>
References: <520765@nixpkgs.nixlore.dev> <520765.patch.7320379406b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520765#discussion_r4054296195
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noweb/package.nix b/pkgs/by-name/no/noweb/package.nix
> @@ -10,13 +10,13 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "noweb";
> -  version = "2.13";
> +  version = "unstable-2026-04-19";

```suggestion
  version = "2.13-unstable-2026-04-19";
```

Per the versioning scheme, it should have a version.
