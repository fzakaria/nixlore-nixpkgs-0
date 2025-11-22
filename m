From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] winchecksec: init at 3.1.0
Date: Sat, 22 Nov 2025 02:56:23 +0000
Message-ID: <463906.rc2551839347@nixpkgs.nixlore.dev>
In-Reply-To: <463906.patch.589f25bdf7f7@nixpkgs.nixlore.dev>
References: <463906@nixpkgs.nixlore.dev> <463906.patch.589f25bdf7f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463906#discussion_r2551839347
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/winchecksec/package.nix b/pkgs/by-name/wi/winchecksec/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "winchecksec";
> +  version = "3.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "trailofbits";
> +    repo = pname;

```suggestion
    repo = "winchecksec";
```
`pname` isn't reused anywhere else
- https://github.com/NixOS/nixpkgs/issues/277994
