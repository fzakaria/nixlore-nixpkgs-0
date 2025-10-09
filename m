From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tsidp: init at 0.0.4, nixos/tsidp: init module
Date: Thu, 09 Oct 2025 04:40:20 +0000
Message-ID: <446033.rc2415550859@nixpkgs.nixlore.dev>
In-Reply-To: <446033.patch.f655c05f894f@nixpkgs.nixlore.dev>
References: <446033@nixpkgs.nixlore.dev> <446033.patch.f655c05f894f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446033#discussion_r2415550859
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ts/tsidp/package.nix b/pkgs/by-name/ts/tsidp/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +buildGoModule (finalAttrs: {
> +  pname = "tsidp";
> +  version = "0.0.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "tailscale";
> +    repo = "tsidp";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
