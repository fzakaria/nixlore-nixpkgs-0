From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imaginepp: init at 6.0.0
Date: Sat, 25 Oct 2025 01:29:27 +0000
Message-ID: <455181.rc2462333449@nixpkgs.nixlore.dev>
In-Reply-To: <455181.patch.efe01556ea68@nixpkgs.nixlore.dev>
References: <455181@nixpkgs.nixlore.dev> <455181.patch.efe01556ea68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455181#discussion_r2462333449
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imaginepp/package.nix b/pkgs/by-name/im/imaginepp/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "imaginepp";
> +  version = "6.0.0";
> +
> +  src = fetchurl {
> +    url = "https://imagine.enpc.fr/~monasse/Imagine++/downloads/ImaginePP-6.0.0-Source.tar.gz";

```suggestion
    url = "https://imagine.enpc.fr/~monasse/Imagine++/downloads/ImaginePP-${version}-Source.tar.gz";
```
