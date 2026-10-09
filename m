From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlink-cli: init at 0.1.18
Date: Fri, 09 Oct 2026 23:11:29 +0000
Message-ID: <563077.rc4235301587@nixpkgs.nixlore.dev>
In-Reply-To: <563077.patch.c4b050da85c3@nixpkgs.nixlore.dev>
References: <563077@nixpkgs.nixlore.dev> <563077.patch.c4b050da85c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563077#discussion_r4235301587
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitlink-cli/package.nix b/pkgs/by-name/gi/gitlink-cli/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  vendorHash = "sha256-lmQ2QsfxZxgp67vSxHGWNMOgdXPLfKVIDqfVAlIY2S0=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X"
> +    "github.com/gitlink-org/gitlink-cli/cmd.Version=v${finalAttrs.version}"

```suggestion
    "github.com/gitlink-org/gitlink-cli/cmd.Version=${finalAttrs.src.tag}"
```
