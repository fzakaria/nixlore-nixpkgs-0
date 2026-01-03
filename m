From: "amazari" <amazari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: readeck
Date: Sat, 03 Jan 2026 21:46:02 +0000
Message-ID: <476716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476716
X-GitHub-Login: amazari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

nix shell github:nixos/nixpkgs#readeck


### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: Cannot build '/nix/store/5p93a9idrmajwp5ccq53dk99rlwklqhp-readeck-0.21.5.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/wx2gdmygk40zy7z3a8p84rpi5rxg5c7m-readeck-0.21.5
       Last 25 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/qb43333cffickawqapm4s4bp51h156n7-source
       > source root is source
       > Running phase: patchPhase
       > Executing npmConfigHook
       > /build/source/web /build/source
       > Configuring npm
       > Validating consistency between /build/source/web/package-lock.json and /nix/store/ryq3pc7ciwq2jm9izl4kn23s391zw5h4-npm-deps/package-lock.json
       > Setting npm_config_cache to /nix/store/ryq3pc7ciwq2jm9izl4kn23s391zw5h4-npm-deps
       > Installing dependencies
       > npm warn Unknown env config "nodedir". This will stop working in the next major version of npm.
       > npm warn Unknown env config "platform". This will stop working in the next major version of npm.
       > npm warn Unknown env config "arch". This will stop working in the next major version of npm.
       > npm error code ENOTCACHED
       > npm error request to https://registry.npmjs.org/domhandler failed: cache mode is 'only-if-cached' but no cached response is available.
       > npm error Log files were not written due to an error writing to the directory: /nix/store/ryq3pc7ciwq2jm9izl4kn23s391zw5h4-npm-deps/_logs
       > npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal
       >
       > ERROR: npm failed to install dependencies
       >
       > Here are a few things you can try, depending on the error:
       > 1. Set `makeCacheWritable = true`
       >   Note that this won't help if npm is complaining about not being able to write to the logs directory -- look above that for the actual error.
       > 2. Set `npmFlags = [ "--legacy-peer-deps" ]`
       >
       For full logs, run:
         nix log /nix/store/5p93a9idrmajwp5ccq53dk99rlwklqhp-readeck-0.21.5.drv
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.2, NixOS, 26.05 (Yarara), 26.05.20251228.c0b0e0f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/8r0lyhxqzm5m6w2vhbmpjkfi63c8f4rp-nixos/nixos`

### Notify maintainers

@JulienMalka @linsui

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
GitHub: https://github.com/NixOS/nixpkgs/issues/476716
