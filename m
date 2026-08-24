From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] replaceVarsWith: enable strictDeps, enable structuredAttrs
Date: Mon, 24 Aug 2026 21:16:04 +0000
Message-ID: <552709.rc3847539945@nixpkgs.nixlore.dev>
In-Reply-To: <552709.patch.92aa4636bcc7@nixpkgs.nixlore.dev>
References: <552709@nixpkgs.nixlore.dev> <552709.patch.92aa4636bcc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552709#discussion_r3847539945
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

Nixpkgs Reference Manual's CommonMark source puts each sentence in its own line.

```suggestion
- `replaceVarsWith` now enables `strictDeps` and `__structuredAttrs` and passing these attributes to the function is no longer allowed.
  By extension, `replaceVars` now also enables `strictDeps` and `__structuredAttrs`.
```
