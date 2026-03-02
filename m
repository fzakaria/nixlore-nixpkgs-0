From: "nettika-cat" <nettika-cat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fluvio: init at 0.18.1
Date: Mon, 02 Mar 2026 15:40:12 +0000
Message-ID: <495549.rc2873140711@nixpkgs.nixlore.dev>
In-Reply-To: <495549.patch.ff3693145966@nixpkgs.nixlore.dev>
References: <495549@nixpkgs.nixlore.dev> <495549.patch.ff3693145966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495549#discussion_r2873140711
X-GitHub-Login: nettika-cat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fluvio/package.nix b/pkgs/by-name/fl/fluvio/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +  cargoHash = "sha256-OAw/nftF63WyE3E+zaVCYYXh37p6HB0ib7WModfXKBA=";
> +
> +  nativeBuildInputs = [
> +    # Necessary because of a hard dependency to the openssl-src rust crate
> +    perl
> +    kubernetes-helm
> +    installShellFiles
> +    # Necessary because the build.rs scripts assume the have git

```suggestion
    # Needed by build.rs scripts
```
