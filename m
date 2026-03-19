From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rgx: init at 0.7.0
Date: Thu, 19 Mar 2026 22:15:11 +0000
Message-ID: <501326.rc2962989845@nixpkgs.nixlore.dev>
In-Reply-To: <501326.patch.944b56a0a4ee@nixpkgs.nixlore.dev>
References: <501326@nixpkgs.nixlore.dev> <501326.patch.944b56a0a4ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501326#discussion_r2962989845
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rg/rgx/package.nix b/pkgs/by-name/rg/rgx/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  cargoHash = "sha256-i1+ZRUFw+EXbs7MRhoFvgz622eH05XZvEiyjYMY9RYM=";
> +
> +  meta = {
> +    homepage = "https://github.com/brevity1swos/rgx";
> +    description = "Terminal regex tester with real-time matching and multi-engine support";
> +    changelog = "https://github.com/brevity1swos/rgx/releases/tag/${finalAttrs.src.tag}";
> +    license = with lib.licenses; [
> +      asl20

```suggestion
      asl20 # or
```
Add a note here
