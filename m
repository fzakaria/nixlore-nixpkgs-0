From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bloody-mouse-fix: init at 1.1
Date: Sun, 14 Jun 2026 14:45:59 +0000
Message-ID: <531667.rc3409711219@nixpkgs.nixlore.dev>
In-Reply-To: <531667.patch.2f63a12254d8@nixpkgs.nixlore.dev>
References: <531667@nixpkgs.nixlore.dev> <531667.patch.2f63a12254d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531667#discussion_r3409711219
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bloody-mouse-fix/package.nix b/pkgs/by-name/bl/bloody-mouse-fix/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "bloody-mouse-fix";
> +  version = "1.1";
> +
> +  src = fetchFromGitHub {
> +  owner = "ItsBenyaamin";
> +  repo = "linux_mouse_fix";
> +  rev = "v${version}";

```suggestion
  tag = "v${version}";
```
