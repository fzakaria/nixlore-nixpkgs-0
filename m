From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nss_latest: 3.119.1 -> 3.120
Date: Fri, 09 Jan 2026 00:01:46 +0000
Message-ID: <478199.c3726435155@nixpkgs.nixlore.dev>
In-Reply-To: <478199@nixpkgs.nixlore.dev>
References: <478199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478199#issuecomment-3726435155
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 478199`
Commit: `1b26cb6ba7e42aa8d9799cd17d8e734db78f173f`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- sitespeed-io

  :white_check_mark: 28 packages built:

- adoptopenjdk-icedtea-web
- android-studio (androidStudioPackages.stable)
- androidStudioPackages.beta
- androidStudioPackages.canary
- androidStudioPackages.dev
- firefox-beta-unwrapped
- firefox-beta-unwrapped.debug
- firefox-beta-unwrapped.symbols
- firefox-devedition-unwrapped
- firefox-devedition-unwrapped.debug
- firefox-devedition-unwrapped.symbols
- firefox-unwrapped
- firefox-unwrapped.debug
- firefox-unwrapped.symbols
- firefoxpwa
- lens
- librewolf-unwrapped
- librewolf-unwrapped.debug
- nordpass
- nss_latest
- nss_latest.dev
- nss_latest.man
- nss_latest.tools
- spotify
- spotifywm
- thunderbird-unwrapped (thunderbird-latest-unwrapped, thunderbirdPackages.thunderbird, thunderbirdPackages.thunderbird-latest)
- thunderbird-unwrapped.debug (thunderbird-latest-unwrapped.debug, thunderbirdPackages.thunderbird-latest.debug, thunderbirdPackages.thunderbird.debug)
- thunderbird-unwrapped.symbols (thunderbird-latest-unwrapped.symbols, thunderbirdPackages.thunderbird-latest.symbols, thunderbirdPackages.thunderbird.symbols)

---

Error logs: `x86_64-linux`

sitespeed-io
<pre>Executing npmConfigHook
Configuring npm
Validating consistency between /build/source/npm-shrinkwrap.json and /nix/store/xqcfchzwdc1fc5ih0wj74hykxrnncsxp-sitespeed-io-38.4.1-npm-deps/package-lock.json
Setting npm_config_cache to /nix/store/xqcfchzwdc1fc5ih0wj74hykxrnncsxp-sitespeed-io-38.4.1-npm-deps
Installing dependencies
npm warn Unknown env config &quot;nodedir&quot;. This will stop working in the next major version of npm.
npm warn Unknown env config &quot;platform&quot;. This will stop working in the next major version of npm.
npm warn Unknown env config &quot;arch&quot;. This will stop working in the next major version of npm.
npm error code ENOTCACHED
npm error request to https://registry.npmjs.org/combined-stream failed: cache mode is &#x27;only-if-cached&#x27; but no cached response is available.
npm error Log files were not written due to an error writing to the directory: /nix/store/xqcfchzwdc1fc5ih0wj74hykxrnncsxp-sitespeed-io-38.4.1-npm-deps/_logs
npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal

ERROR: npm failed to install dependencies

Here are a few things you can try, depending on the error:
1. Set `makeCacheWritable = true`
  Note that this won&#x27;t help if npm is complaining about not being able to write to the logs directory -- look above that for the actual error.
2. Set `npmFlags = [ &quot;--legacy-peer-deps&quot; ]`
</pre>
