From: "fmoda3" <fmoda3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] homebridge-config-ui-x: 5.6.0 -> 5.8.0
Date: Sun, 05 Oct 2025 20:09:51 +0000
Message-ID: <447236.c3369295795@nixpkgs.nixlore.dev>
In-Reply-To: <447236@nixpkgs.nixlore.dev>
References: <447236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447236#issuecomment-3369295795
X-GitHub-Login: fmoda3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, the log for that `aarch64-linux` failure maybe indicates a transient IO error on disk?

```
homebridge-config-ui-x> Error: couldn't fetch node_modules/@esbuild/darwin-arm64 at https://registry.npmjs.org/@esbuild/darwin-arm64/-/darwin-arm64-0.25.10.tgz: unknown error
homebridge-config-ui-x> 
homebridge-config-ui-x> Caused by:
homebridge-config-ui-x>     [23] Failed writing received data to disk/application
error: Cannot build '/nix/store/7adk5f88y3d4rp1qqq2i0vqzrkbq1r1i-homebridge-config-ui-x-5.8.0-npm-deps.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/vqxka0lz74vfsn99kzjjc79q318s57v8-homebridge-config-ui-x-5.8.0-npm-deps
       Last 12 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/d7mx5xwmjnkvlk0a9vxczbyhx9lgj4wx-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > Error: couldn't fetch node_modules/@esbuild/darwin-arm64 at https://registry.npmjs.org/@esbuild/darwin-arm64/-/darwin-arm64-0.25.10.tgz: unknown error
       >
       > Caused by:
       >     [23] Failed writing received data to disk/application
```
