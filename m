From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noogle-search: init at 0.2.0
Date: Thu, 12 Feb 2026 23:28:50 +0000
Message-ID: <487263.rc2801531676@nixpkgs.nixlore.dev>
In-Reply-To: <487263.patch.57201334cbd8@nixpkgs.nixlore.dev>
References: <487263@nixpkgs.nixlore.dev> <487263.patch.57201334cbd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487263#discussion_r2801531676
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noogle-search/package.nix b/pkgs/by-name/no/noogle-search/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "noogle-search";
> +  version = "0.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "argosnothing";
> +    repo = "noogle-search";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
