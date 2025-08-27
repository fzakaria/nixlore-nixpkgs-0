From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: satisfactorymodmanager
Date: Wed, 27 Aug 2025 08:06:23 +0000
Message-ID: <437439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437439
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

add satisfactorymodmanager and rebuild

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/search?query=satisfactorymodmanager
https://hydra.nixos.org/build/305685249

### Relevant log output

```console
: builder for '/nix/store/z4fhlradimvz2amfgj1xhrg37yp3fs07-satisfactorymodmanager-3.0.3.drv' failed with exit code 1;
       last 25 log lines:
       >     8:03:28 AM [vite-plugin-svelte] options.hot is enabled but does not work on production build, forcing it to false
       >     8:03:28 AM [vite-plugin-svelte] you are building for production but compilerOptions.dev is true, forcing it to false
       >     Browserslist: caniuse-lite is outdated. Please run:
       >       npx update-browserslist-db@latest
       >       Why you should do it regularly: https://github.com/browserslist/update-db#readme
       >     x Build failed in 2.66s
       >     error during build:
       >     [vite:css] [postcss] Cannot read properties of undefined (reading 'call')
       >     file: /build/source/frontend/src/_global.postcss:undefined:NaN
       >         at /build/source/frontend/tailwind.config.ts:28:24
       >         at evalModule (/build/source/frontend/node_modules/.pnpm/jiti@1.21.0/node_modules/jiti/dist/jiti.js:1:256443)
       >         at jiti (/build/source/frontend/node_modules/.pnpm/jiti@1.21.0/node_modules/jiti/dist/jiti.js:1:254371)
       >         at /build/source/frontend/node_modules/.pnpm/tailwindcss@3.3.6/node_modules/tailwindcss/lib/lib/load-config.js:48:30
       >         at loadConfig (/build/source/frontend/node_modules/.pnpm/tailwindcss@3.3.6/node_modules/tailwindcss/lib/lib/load-config.js:50:6)
       >         at getTailwindConfig (/build/source/frontend/node_modules/.pnpm/tailwindcss@3.3.6/node_modules/tailwindcss/lib/lib/setupTrackingContext.js:71:116)
       >         at /build/source/frontend/node_modules/.pnpm/tailwindcss@3.3.6/node_modules/tailwindcss/lib/lib/setupTrackingContext.js:100:92
       >         at /build/source/frontend/node_modules/.pnpm/tailwindcss@3.3.6/node_modules/tailwindcss/lib/processTailwindFeatures.js:48:11
       >         at plugins (/build/source/frontend/node_modules/.pnpm/tailwindcss@3.3.6/node_modules/tailwindcss/lib/plugin.js:38:69)
       >         at LazyResult.runOnRoot (/build/source/frontend/node_modules/.pnpm/postcss@8.4.47/node_modules/postcss/lib/lazy-result.js:329:16)
       >
       >   ERROR   exit status 1
       >
       >   ERROR   exit status 1
       >  ♥   If Wails is useful to you or your company, please consider sponsoring the project:
       > https://github.com/sponsors/leaanthony
       For full logs, run:
         nix log /nix/store/z4fhlradimvz2amfgj1xhrg37yp3fs07-satisfactorymodmanager-3.0.3.drv
```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.16.1-zen1, NixOS, 25.11 (Xantusia), 25.11.20250819.2007595`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/pxnx7dbr0pz3qpgw2r315wdbb00afdw7-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/437439
