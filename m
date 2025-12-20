From: "detroyejr" <detroyejr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ark: init wrapper
Date: Sat, 20 Dec 2025 18:54:40 +0000
Message-ID: <471079.rc2637275231@nixpkgs.nixlore.dev>
In-Reply-To: <471079.r3601224329@nixpkgs.nixlore.dev>
References: <471079@nixpkgs.nixlore.dev> <471079.r3601224329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471079#discussion_r2637275231
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/wrapper-ark.nix b/pkgs/development/r-modules/wrapper-ark.nix
> @@ -0,0 +1,38 @@
> [...]
> +runCommand (ark.name + "-wrapper")
> +  {
> +    preferLocalBuild = true;
> +    allowSubstitutes = false;
> +
> +    buildInputs = [
> +      R
> +      ark

```suggestion
      ark
      jq
```
