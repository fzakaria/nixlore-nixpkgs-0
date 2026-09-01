From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nextpnr: Update to 0.11.1 and add support for nexus and gatemate
Date: Tue, 01 Sep 2026 23:52:56 +0000
Message-ID: <557828.rc3909494098@nixpkgs.nixlore.dev>
In-Reply-To: <557828.patch.692a2c37467a@nixpkgs.nixlore.dev>
References: <557828@nixpkgs.nixlore.dev> <557828.patch.692a2c37467a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557828#discussion_r3909494098
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prjoxide/package.nix b/pkgs/by-name/pr/prjoxide/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    inherit rev;
> +
> +    owner = "gatecat";
> +    repo = "prjoxide";
> +    hash = "sha256-qnfjiN+gd2zc/7uuySc8KlLnp/vmTbiF0s379GH7g4M=";

```suggestion
  version = "0.1-unstable-2026-07-19";
  __structuredAttrs = true;

  src = fetchFromGitHub {
    owner = "gatecat";
    repo = "prjoxide";
    rev = "ea3fe12094dec200afcecdf9ed3306f82e6e3eb2";
    hash = "sha256-qnfjiN+gd2zc/7uuySc8KlLnp/vmTbiF0s379GH7g4M=";
```

No need to expose `rev` here.
