From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] replaceVarsWith: enable strictDeps, enable structuredAttrs
Date: Tue, 25 Aug 2026 07:44:33 +0000
Message-ID: <552709.rc3850603572@nixpkgs.nixlore.dev>
In-Reply-To: <552709.rc3847539945@nixpkgs.nixlore.dev>
References: <552709@nixpkgs.nixlore.dev> <552709.rc3847539945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552709#discussion_r3850603572
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
> @@ -111,6 +111,8 @@
>      Users who must continue using ingress-nginx will now need to manually provide the rke2-images-ingress-nginx tarball.
>    - Future Removal: The ingress-nginx chart will not receive any additional updates and will be completely removed in v1.37 for community users.
>  
> +- `replaceVarsWith` now enables `strictDeps` and `__structuredAttrs` and passing these attributes to the function is no longer allowed. By extension, `replaceVars` now also enables `strictDeps` and `__structuredAttrs`.

I personally don't because It's the same change, bit I don't mind if you do.

In this specific case, we could also write:

```md
- `replaceVarsWith` (and `replaceVars`) ...
```
