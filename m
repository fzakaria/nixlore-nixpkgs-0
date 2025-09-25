From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noxdir: init at 0.9.0
Date: Thu, 25 Sep 2025 05:24:38 +0000
Message-ID: <445937.rc2377768446@nixpkgs.nixlore.dev>
In-Reply-To: <445937.patch.75db06847d30@nixpkgs.nixlore.dev>
References: <445937@nixpkgs.nixlore.dev> <445937.patch.75db06847d30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445937#discussion_r2377768446
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noxdir/package.nix b/pkgs/by-name/no/noxdir/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +buildGoModule rec {
> +  pname = "noxdir";
> +  version = "0.8.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "crumbyte";
> +    repo = pname;

do not reuse pname, write out repo names explicitly
```suggestion
    repo = "noxdir";
```
