From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oscgoesbrrr: init at 2.1.20
Date: Thu, 19 Mar 2026 12:10:24 +0000
Message-ID: <501153.rc2959631431@nixpkgs.nixlore.dev>
In-Reply-To: <501153.patch.64da4ae72c12@nixpkgs.nixlore.dev>
References: <501153@nixpkgs.nixlore.dev> <501153.patch.64da4ae72c12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501153#discussion_r2959631431
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/oscgoesbrrr/package.nix b/pkgs/by-name/os/oscgoesbrrr/package.nix
> @@ -0,0 +1,128 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "oscgoesbrrr";
> +  version = "2.1.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "OscToys";
> +    repo = "OscGoesBrrr";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
