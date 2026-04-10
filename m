From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] texlive.withPackages: use new buildEnv (finalAttrs: ...), init texliveFullWithDocs
Date: Fri, 10 Apr 2026 19:59:37 +0000
Message-ID: <506700.rc3066482507@nixpkgs.nixlore.dev>
In-Reply-To: <506700.patch.def81ecac497@nixpkgs.nixlore.dev>
References: <506700@nixpkgs.nixlore.dev> <506700.patch.def81ecac497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506700#discussion_r3066482507
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix b/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix

```
- Attribute `pkgs.texliveFullWithDocs` is a new package with `strictDeps` unset or set to `false`.
  Please enable `strictDeps = true;` in pkgs/top-level/all-packages.nix.
 (NPV-164)
This PR introduces additional instances of discouraged patterns as listed above. Please fix them before merging.
```
Does `buildEnv` support `strictDeps = true`?
