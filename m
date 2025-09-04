From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] irtt: init at 0.9.1
Date: Thu, 04 Sep 2025 14:00:44 +0000
Message-ID: <440150.rc2322287532@nixpkgs.nixlore.dev>
In-Reply-To: <440150.patch.1e9b76630ab9@nixpkgs.nixlore.dev>
References: <440150@nixpkgs.nixlore.dev> <440150.patch.1e9b76630ab9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440150#discussion_r2322287532
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ir/irtt/package.nix b/pkgs/by-name/ir/irtt/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +buildGoModule rec {
> +  pname = "irtt";
> +  version = "0.9.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "heistp";
> +    repo = "irtt";
> +    rev = "v${version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
