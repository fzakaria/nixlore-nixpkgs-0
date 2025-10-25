From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mugshot: init at 0.4.3
Date: Sat, 25 Oct 2025 08:28:59 +0000
Message-ID: <454444.rc2462664349@nixpkgs.nixlore.dev>
In-Reply-To: <454444.patch.9f0b186d5f52@nixpkgs.nixlore.dev>
References: <454444@nixpkgs.nixlore.dev> <454444.patch.9f0b186d5f52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454444#discussion_r2462664349
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/mugshot/package.nix b/pkgs/by-name/mu/mugshot/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +  build-system = with python3Packages; [
> +    setuptools
> +  ];
> +
> +  src = fetchFromGitHub {
> +    owner = "bluesabre";
> +    repo = "mugshot";
> +    rev = "mugshot-0.4.3";

```suggestion
    tag = "mugshot-${version}";
```
