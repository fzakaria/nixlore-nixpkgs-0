From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: git*: test t7703-repack-geometric.sh is flaky?
Date: Wed, 11 Mar 2026 09:53:21 +0000
Message-ID: <498789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498789
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

During some large rebuilds of my system based on `staging` at least three builds of git (`git`, `gitMinimal`, `git-with-svn`) failed with

```
> t7703-repack-geometric.sh (Wstat: 256 (exited 1) Tests: 18 Failed: 1)
>   Failed test:  12
>   Non-zero exit status: 1
```

and built fine when I started the build again. Has anyone else encountered this or is this purely on my end?
I have `structuredAttrs` enabled by default for this build, but I don't see how this would cause this error.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.16, NixOS, 26.05 (Yarara), 26.05.20260308.9dcb002`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/498789
