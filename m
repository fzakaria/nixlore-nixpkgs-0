From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lumen: init at 2.30.0
Date: Sun, 28 Jun 2026 22:01:17 +0000
Message-ID: <535385.rc3488601921@nixpkgs.nixlore.dev>
In-Reply-To: <535385.patch.749e9997a6e5@nixpkgs.nixlore.dev>
References: <535385@nixpkgs.nixlore.dev> <535385.patch.749e9997a6e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535385#discussion_r3488601921
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lumen/package.nix b/pkgs/by-name/lu/lumen/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  checkFlags = [
> +    "--skip=vcs::git::tests::test_get_merge_base_returns_ancestor"
> +    "--skip=vcs::git::tests::test_working_copy_parent_ref_returns_head"
> +  ];
> +
> +  meta = {
> +    description = "A fast terminal diff viewer and code review TUI";
> +    homepage = "https://github.com/jnsahaj/lumen";

```suggestion
    homepage = "https://github.com/jnsahaj/lumen";
    changelog = "https://github.com/jnsahaj/lumen/releases/tag/${finalAttrs.src.tag}";
```
