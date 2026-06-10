From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm_11: 11.5.2 -> 11.5.3
Date: Wed, 10 Jun 2026 15:35:30 +0000
Message-ID: <530343.c4671852042@nixpkgs.nixlore.dev>
In-Reply-To: <530343@nixpkgs.nixlore.dev>
References: <530343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530343#issuecomment-4671852042
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 530343`
Commit: `d2ae71d858f094f94520e34c11cfa63320ad8e64`

---
### `aarch64-darwin`

  :x: 3 packages failed to build:

- authelia
- chiri
- it-tools

  :white_check_mark: 17 packages built:

- astro-language-server
- autobrr
- home-assistant-custom-lovelace-modules.atomic-calendar-revive
- misskey
- murmure
- openlist
- openspec
- pnpm
- qui
- rmfakecloud
- sketchybar-app-font
- taze
- tests.pnpm.pnpm_11_v3
- tests.pnpm.pnpm_11_v4
- tranquil-pds-frontend
- vimPlugins.nvim-vtsls
- vtsls

---

chiri
<pre>   Compiling icu_calendar v2.2.1
   Compiling dirs v5.0.1
   Compiling cms v0.3.0-pre.2
warning: Chiri@0.9.1: Inherited flag &quot;-fno-omit-frame-pointer&quot; is not supported by the currently used CC
warning: Chiri@0.9.1: Warning: supplying the --target arm64-apple-macosx != arm64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
warning: Chiri@0.9.1: Inherited flag &quot;-fno-omit-frame-pointer&quot; is not supported by the currently used CC
warning: Chiri@0.9.1: Warning: supplying the --target arm64-apple-macosx != arm64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
warning: Chiri@0.9.1: Inherited flag &quot;-fno-omit-frame-pointer&quot; is not supported by the currently used CC
warning: Chiri@0.9.1: Warning: supplying the --target arm64-apple-macosx != arm64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
warning: Chiri@0.9.1: Inherited flag &quot;-fno-omit-frame-pointer&quot; is not supported by the currently used CC
warning: Chiri@0.9.1: Warning: supplying the --target arm64-apple-macosx != arm64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
Removed unused commands from deep-link: register, unregister, is_registered
   Compiling tauri-plugin-single-instance v2.4.2
   Compiling iana-time-zone v0.1.65
    Finished `release` profile [optimized] target(s) in 3m 05s
       Built application at: /nix/var/nix/builds/nix-20453-3330238723/source/target/aarch64-apple-darwin/release/Chiri
     Running beforeBundleCommand `cd src-tauri &amp;&amp; ./fix-libs.sh`
        Warn sw_vers command failed with Os { code: 2, kind: NotFound, message: &quot;No such file or directory&quot; }
sh: ./fix-libs.sh: /usr/bin/env: bad interpreter: Operation not permitted
       Error beforeBundleCommand `cd src-tauri &amp;&amp; ./fix-libs.sh` failed with exit code 126</pre>
