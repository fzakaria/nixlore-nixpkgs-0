From: "CommentatorForAll" <CommentatorForAll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: satisfactorymodmanager
Date: Fri, 03 Oct 2025 18:04:43 +0000
Message-ID: <448296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448296
X-GitHub-Login: CommentatorForAll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Steps to reproduce

add `satisfactorymodmanager` to you system packages

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/308416372

### Relevant log output

```console
error during build:
    [vite:css] [postcss] Cannot read properties of undefined (reading 'call')
    file: /build/source/frontend/src/_global.postcss:undefined:NaN
        at /build/source/frontend/tailwind.config.ts:28:24
        at evalModule (/build/source/frontend/node_modules/.pnpm/jiti@1.21.0/node_modules/jiti/dist/jiti.js:1:256443)
        at jiti (/build/source/frontend/node_modules/.pnpm/jiti@1.21.0/node_modules/jiti/dist/jiti.js:1:254371)
        at /build/source/frontend/node_modules/.pnpm/tailwindcss@3.3.6/node_modules/tailwindcss/lib/lib/load-config.js:48:30
        at loadConfig (/build/source/frontend/node_modules/.pnpm/tailwindcss@3.3.6/node_modules/tailwindcss/lib/lib/load-config.js:50:6)
        at getTailwindConfig (/build/source/frontend/node_modules/.pnpm/tailwindcss@3.3.6/node_modules/tailwindcss/lib/lib/setupTrackingContext.js:71:116)
        at /build/source/frontend/node_modules/.pnpm/tailwindcss@3.3.6/node_modules/tailwindcss/lib/lib/setupTrackingContext.js:100:92
        at /build/source/frontend/node_modules/.pnpm/tailwindcss@3.3.6/node_modules/tailwindcss/lib/processTailwindFeatures.js:48:11
        at plugins (/build/source/frontend/node_modules/.pnpm/tailwindcss@3.3.6/node_modules/tailwindcss/lib/plugin.js:38:69)
        at LazyResult.runOnRoot (/build/source/frontend/node_modules/.pnpm/postcss@8.4.47/node_modules/postcss/lib/lazy-result.js:329:16)
    
  ERROR   exit status 1
```

### Additional context

_No response_

### System metadata

fetching path input 'path:/nix/store/24qw2z8xgh1zd36vm52ackgzj84qqq9b-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.45, NixOS, 25.05 (Warbler), 25.05.20250909.d179d77`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/perovskite/.config/nix/nix.conf:/nix/store/bd2v6nl411prbg2nzxqv8rc147jms04k-plasma-workspace-6.3.6/etc/xdg/nix/nix.conf:/nix/store/3az76rm41sykvkyli2kgjfdvc6w2y1d7-kglobalacceld-6.3.6/etc/xdg/nix/nix.conf:/nix/store/rznvmrji7lcszdifqn9fqz8a3dh38dgs-baloo-6.14.0/etc/xdg/nix/nix.conf:/home/perovskite/.config/kdedefaults/nix/nix.conf:/nix/store/bd2v6nl411prbg2nzxqv8rc147jms04k-plasma-workspace-6.3.6/etc/xdg/nix/nix.conf:/nix/store/3az76rm41sykvkyli2kgjfdvc6w2y1d7-kglobalacceld-6.3.6/etc/xdg/nix/nix.conf:/nix/store/rznvmrji7lcszdifqn9fqz8a3dh38dgs-baloo-6.14.0/etc/xdg/nix/nix.conf:/home/perovskite/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/perovskite/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/perovskite/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/perovskite/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/dc415xs9m5fpj1ajp5z0wvrw6xm7xy1k-lix-2.93.3/share`
 - nixpkgs: `/nix/store/24qw2z8xgh1zd36vm52ackgzj84qqq9b-source`



### Notify maintainers

@TomaSajt 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/448296
