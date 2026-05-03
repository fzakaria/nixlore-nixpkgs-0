From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vaultwarden: 1.35.8 -> 1.36.0
Date: Sun, 03 May 2026 13:53:18 +0000
Message-ID: <516109.c4366326786@nixpkgs.nixlore.dev>
In-Reply-To: <516109@nixpkgs.nixlore.dev>
References: <516109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516109#issuecomment-4366326786
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
building '/nix/store/28wsr4zjpvv809l84wz858ybjfjyml2j-vaultwarden-webvault-2026.4.1+0.drv'
Running phase: unpackPhase
unpacking source archive /nix/store/b40y8l7d4f94qgs2cyi17rsmw0dhgaw8-source
source root is source
Running phase: patchPhase
Executing npmConfigHook
Configuring npm
Validating consistency between /build/source/package-lock.json and /nix/store/6ibr8snlx2ai4isp4p2igkg4hqy7rg79-vaultwarden-webvault-2026.4.1+0-npm-deps/package-lock.json
Making cache writable
Setting npm_config_cache to /build/cache
Installing dependencies
npm warn Unknown env config "build-from-source". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
npm warn Unknown env config "nodedir". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
npm warn Unknown env config "platform". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
npm warn Unknown env config "arch". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
npm error code ETARGET
npm error notarget No matching version found for @napi-rs/cli@3.5.1.
npm error notarget In most cases you or one of your dependencies are requesting
npm error notarget a package version that doesn't exist.
npm error A complete log of this run can be found in: /build/cache/_logs/2026-05-03T13_53_00_575Z-debug-0.log

ERROR: npm failed to install dependencies

Here are a few things you can try, depending on the error:
1. Set `npmDepsFetcherVersion = 2` (and update `npmDepsHash`)
2. Set `makeCacheWritable = true`
  Note that this won't help if npm is complaining about not being able to write to the logs directory -- look above that for the actual error.
3. Set `npmFlags = [ "--legacy-peer-deps" ]`
```
