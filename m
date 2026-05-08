From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-feature-combinations: init at 0.0.52
Date: Fri, 08 May 2026 18:13:37 +0000
Message-ID: <518134.rc3210533111@nixpkgs.nixlore.dev>
In-Reply-To: <518134.patch.7c92443205f0@nixpkgs.nixlore.dev>
References: <518134@nixpkgs.nixlore.dev> <518134.patch.7c92443205f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518134#discussion_r3210533111
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-feature-combinations/package.nix b/pkgs/by-name/ca/cargo-feature-combinations/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "cargo-feature-combinations";
> +  version = "0.0.52";
> +
> +  src = fetchFromGitHub {
> +    owner = "romnn";
> +    repo = "cargo-feature-combinations";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
