From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wordpress: add new release, drop unmaintained version, upgrade packages
Date: Fri, 22 May 2026 19:30:11 +0000
Message-ID: <523127.c4522135225@nixpkgs.nixlore.dev>
In-Reply-To: <523127@nixpkgs.nixlore.dev>
References: <523127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523127#issuecomment-4522135225
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
       Last 7 log lines:
       > - Attribute `pkgs.wordpress_7_0` is a new package with `strictDeps` unset or set to `false`.
       >   Please enable `strictDeps = true;` in pkgs/top-level/all-packages.nix.
       >  (NPV-164)
       > - Attribute `pkgs.wordpress_7_0` is a new package with `__structuredAttrs` unset or set to `false`.
       >   Please enable `__structuredAttrs = true;` in pkgs/top-level/all-packages.nix.
       >  (NPV-166)
       > This PR introduces additional instances of discouraged patterns as listed above. Please fix them before merging.
```

Well great. I guess this requires the generic.nix to have `__structuredAttrs = true;`? Or do we only override 7.0?
Adding it to generic for now.
