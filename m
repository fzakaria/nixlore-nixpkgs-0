From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ouroboros-ai: init at 0.51.1
Date: Fri, 14 Aug 2026 09:41:40 +0000
Message-ID: <551171.rc3782668797@nixpkgs.nixlore.dev>
In-Reply-To: <551171.patch.d487ed05f72c@nixpkgs.nixlore.dev>
References: <551171@nixpkgs.nixlore.dev> <551171.patch.d487ed05f72c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551171#discussion_r3782668797
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ou/ouroboros-ai/package.nix b/pkgs/by-name/ou/ouroboros-ai/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +      into a pinned acceptance spec, then loops coding agents against it:
> +      each iteration is generated, independently verified against the spec,
> +      and re-attempted on failure. The verify command and expected output
> +      are withheld from the worker contract, so agents cannot overfit to
> +      the checker.
> +    '';
> +    homepage = "https://github.com/Q00/ouroboros";
> +    changelog = "https://github.com/Q00/ouroboros/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/Q00/ouroboros/releases/tag/${finalAttrs.src.tag}";
```
