From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwproton-bin: init at dwproton-10.0-22
Date: Tue, 07 Apr 2026 01:38:50 +0000
Message-ID: <503230.rc3042458312@nixpkgs.nixlore.dev>
In-Reply-To: <503230.patch.4614562e259b@nixpkgs.nixlore.dev>
References: <503230@nixpkgs.nixlore.dev> <503230.patch.4614562e259b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503230#discussion_r3042458312
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dw/dwproton-bin/package.nix b/pkgs/by-name/dw/dwproton-bin/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  fetchzip,
> +  writeScript,
> +  proton-ge-bin,
> +
> +  steamDisplayName ? "dwproton",
> +}:
> +proton-ge-bin.overrideAttrs (
> +  finalAttrs: _previousAttrs: {

```suggestion
  finalAttrs: _: {
```
