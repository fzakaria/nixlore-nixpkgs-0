From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] benchmark: init at 1.10.0
Date: Fri, 09 Oct 2026 13:12:38 +0000
Message-ID: <440766.rc4230455987@nixpkgs.nixlore.dev>
In-Reply-To: <440766.patch.786d7f116572@nixpkgs.nixlore.dev>
References: <440766@nixpkgs.nixlore.dev> <440766.patch.786d7f116572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440766#discussion_r4230455987
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/benchmark/package.nix b/pkgs/by-name/be/benchmark/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "benchmark";
> +  version = "1.9.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "google";
> +    repo = "benchmark";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
