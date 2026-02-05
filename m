From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo-mcp: init at 2.8.0
Date: Thu, 05 Feb 2026 20:10:41 +0000
Message-ID: <486589.rc2770950812@nixpkgs.nixlore.dev>
In-Reply-To: <486589.patch.1fb1195f2e87@nixpkgs.nixlore.dev>
References: <486589@nixpkgs.nixlore.dev> <486589.patch.1fb1195f2e87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486589#discussion_r2770950812
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/forgejo-mcp/package.nix b/pkgs/by-name/fo/forgejo-mcp/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +buildGoModule (finalAttrs: {
> +  pname = "forgejo-mcp";
> +  version = "2.8.0";
> +
> +  src = fetchFromCodeberg {
> +    owner = "goern";
> +    repo = "forgejo-mcp";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
