From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracy: 0.11.1 -> {0.11.1, 0.12.2, 0.13.1}
Date: Sun, 04 Jan 2026 16:13:52 +0000
Message-ID: <476455.rc2659768627@nixpkgs.nixlore.dev>
In-Reply-To: <476455.patch.add0b2ae1423@nixpkgs.nixlore.dev>
References: <476455@nixpkgs.nixlore.dev> <476455.patch.add0b2ae1423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476455#discussion_r2659768627
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tracy/package.nix b/pkgs/by-name/tr/tracy/package.nix
> @@ -22,109 +26,186 @@
> [...]
> +      patches ? [ ],
> +      extraBuildInputs ? [ ],
> +    }:
> +    stdenv.mkDerivation {
> +      inherit patches;
> +
> +      pname = "tracy";
> +      version = "${version}";

```suggestion
      inherit version;
```
