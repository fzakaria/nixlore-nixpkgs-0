From: "justanoobcoder" <justanoobcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seedfiles: init at 1.7.2
Date: Thu, 10 Sep 2026 09:15:48 +0000
Message-ID: <561807.rc3977483404@nixpkgs.nixlore.dev>
In-Reply-To: <561807.patch.deec6149fad6@nixpkgs.nixlore.dev>
References: <561807@nixpkgs.nixlore.dev> <561807.patch.deec6149fad6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561807#discussion_r3977483404
X-GitHub-Login: justanoobcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/seedfiles/package.nix b/pkgs/by-name/se/seedfiles/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  ninja,
> +  nix-update-script,
> +  pkg-config,
> +  stdenv,
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "seedfiles";
> +  version = "v1.7.2";

```suggestion
  version = "1.7.2";
```
