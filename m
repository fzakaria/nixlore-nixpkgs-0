From: "Kirottu" <Kirottu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: dolphin-emu
Date: Tue, 07 Oct 2025 12:09:06 +0000
Message-ID: <449484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449484
X-GitHub-Login: Kirottu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Try to add dolphin-emu from latest Nixpkgs (nixos-unstable) to the system.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/308812868

### Relevant log output
```console
error: builder for '/nix/store/xljm08ffpp9bya8lkjs2wm1vcq44p3xz-dolphin-emu-2509.drv' failed with exit code 1;
       last 25 log lines:
       > -- Using system SFML
       > -- Found MINIUPNPC: /nix/store/ky7zy5hx203v97xlyd0qcd91lc3ywfs7-miniupnpc-2.3.3/include/miniupnpc (found suitable version "2.3.3", minimum required is "1.6")
       > -- Using system MINIUPNPC
       > -- Found MBEDTLS: /nix/store/cx4js2h7gfysgad0r8m92nbai79d7i8s-mbedtls-2.28.10/include (found suitable version "2.28.10", minimum required is "2.28")
       > -- Using system MBEDTLS
       > -- Found CURL: /nix/store/y8n3yqamx85486qd3awiv91s55abkymc-curl-8.16.0/lib/libcurl.so (found version "8.16.0")
       > -- Using system CURL
       > -- Performing Test Iconv_IS_BUILT_IN
       > -- Performing Test Iconv_IS_BUILT_IN - Success
       > -- Found Iconv: built in to C library
       > -- Using system Iconv
       > -- Found HIDAPI: /nix/store/q1v3yi4jkssymhvbdw2n88y1wwda65hp-hidapi-0.15.0/lib/libhidapi-hidraw.so
       > -- Using system HIDAPI
       > -- Using static DiscordRPC from Externals
       > CMake Error at Externals/discord-rpc/CMakeLists.txt:1 (cmake_minimum_required):
       >   Compatibility with CMake < 3.5 has been removed from CMake.
       >
       >   Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
       >   to tell CMake that the project requires at least <min> but has been updated
       >   to work with policies introduced by <max> or earlier.
       >
       >   Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.
       >
       >
       > -- Configuring incomplete, errors occurred!
       For full logs, run 'nix log /nix/store/xljm08ffpp9bya8lkjs2wm1vcq44p3xz-dolphin-emu-2509.drv'.
```
### Additional context

_No response_

### System metadata

fetching path input 'path:/nix/store/9v6qa656sq3xc58vkxslqy646p0ajj61-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.9, NixOS, 25.11 (Xantusia), 25.11.20251002.7df7ff7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/kirottu/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/kirottu/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/kirottu/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/kirottu/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/23a2fc0ha64j2ygaq8b9gaqc5sb0whf7-lix-2.93.3/share`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/9v6qa656sq3xc58vkxslqy646p0ajj61-source`

### Notify maintainers

@pbsds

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
GitHub: https://github.com/NixOS/nixpkgs/issues/449484
