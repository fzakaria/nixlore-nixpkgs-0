From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onyx: init at 2.0.12
Date: Sun, 07 Sep 2025 12:27:17 +0000
Message-ID: <440913.rc2328663316@nixpkgs.nixlore.dev>
In-Reply-To: <440913.patch.f004867c7f81@nixpkgs.nixlore.dev>
References: <440913@nixpkgs.nixlore.dev> <440913.patch.f004867c7f81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440913#discussion_r2328663316
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onyx/package.nix b/pkgs/by-name/on/onyx/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +flutter.buildFlutterApplication rec {
> +  pname = "onyx";
> +  version = "2.0.12";
> +
> +  src = fetchFromGitHub {
> +    owner = "onyx-lyon1";
> +    repo = "onyx";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
