From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matebook-applet: init at 3.1.0
Date: Thu, 28 Aug 2025 02:52:19 +0000
Message-ID: <437685.rc2306006247@nixpkgs.nixlore.dev>
In-Reply-To: <437685.patch.36010df39c14@nixpkgs.nixlore.dev>
References: <437685@nixpkgs.nixlore.dev> <437685.patch.36010df39c14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437685#discussion_r2306006247
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matebook-applet/package.nix b/pkgs/by-name/ma/matebook-applet/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +buildGoModule rec {
> +  pname = "matebook-applet";
> +  version = "3.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "nekr0z";
> +    repo = "matebook-applet";
> +    rev = "v${version}";

tag is preferred for tags

```suggestion
    tag = "v${version}";
```
