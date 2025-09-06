From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ostui: init at 1.0.4
Date: Sat, 06 Sep 2025 16:34:20 +0000
Message-ID: <440684.rc2327880164@nixpkgs.nixlore.dev>
In-Reply-To: <440684.patch.e4a2bc9fa778@nixpkgs.nixlore.dev>
References: <440684@nixpkgs.nixlore.dev> <440684.patch.e4a2bc9fa778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440684#discussion_r2327880164
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/ostui/package.nix b/pkgs/by-name/os/ostui/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +buildGoModule rec {
> +  pname = "ostui";
> +  version = "1.0.3";
> +
> +  src = fetchFromSourcehut {
> +    owner = "~ser";
> +    repo = "ostui";
> +    rev = "v${version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
