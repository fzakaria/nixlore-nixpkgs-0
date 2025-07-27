From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tattoy: init at 0.1.8
Date: Sun, 27 Jul 2025 12:59:27 +0000
Message-ID: <428828.rc2233972719@nixpkgs.nixlore.dev>
In-Reply-To: <428828.patch.f8899e00ce89@nixpkgs.nixlore.dev>
References: <428828@nixpkgs.nixlore.dev> <428828.patch.f8899e00ce89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428828#discussion_r2233972719
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tattoy/package.nix b/pkgs/by-name/ta/tattoy/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +rustPlatform.buildRustPackage (attrs: {
> +  pname = "tattoy";
> +  version = "tattoy-v0.1.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "tattoy-org";
> +    repo = "tattoy";
> +    tag = attrs.version;

```suggestion
  version = "0.1.7";

  src = fetchFromGitHub {
    owner = "tattoy-org";
    repo = "tattoy";
    tag = "tattoy-v${attrs.version}";
```
Also commit message
