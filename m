From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beans: init at 0.4.0
Date: Sun, 08 Feb 2026 23:14:21 +0000
Message-ID: <481702.rc2780025725@nixpkgs.nixlore.dev>
In-Reply-To: <481702.patch.d62cb84da720@nixpkgs.nixlore.dev>
References: <481702@nixpkgs.nixlore.dev> <481702.patch.d62cb84da720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481702#discussion_r2780025725
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beans/package.nix b/pkgs/by-name/be/beans/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +buildGoModule (finalAttrs: {
> +  pname = "beans";
> +  version = "0.4.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "hmans";
> +    repo = "beans";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
