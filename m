From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deskreen: 2.0.4 -> 3.2.1
Date: Tue, 23 Dec 2025 02:29:44 +0000
Message-ID: <472261.c3684825013@nixpkgs.nixlore.dev>
In-Reply-To: <472261@nixpkgs.nixlore.dev>
References: <472261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472261#issuecomment-3684825013
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #472261
- Attribute: `deskreen`
- System: `x86_64-linux`

### Step 1: Build Source (`.src`)

- **Command**: `nix build --print-build-logs --no-link --substituters '' --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).deskreen.src'`
- **Status**: Exit Code: 0

Source Build Logs
```
this derivation will be built:
  /nix/store/rwzdzslj4bzgad246a5j7wlyzsrir1l4-deskreen-ce-3.2.1-x86_64.AppImage.drv
building '/nix/store/rwzdzslj4bzgad246a5j7wlyzsrir1l4-deskreen-ce-3.2.1-x86_64.AppImage.drv'...
deskreen-ce> structuredAttrs is enabled
deskreen-ce> 
deskreen-ce> trying https://github.com/pavlobu/deskreen/releases/download/v3.2.1/deskreen-ce-3.2.1-x86_64.AppImage
deskreen-ce>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
deskreen-ce>                                  Dload  Upload   Total   Spent    Left  Speed
deskreen-ce>   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
deskreen-ce> 100 147.0M 100 147.0M   0     0 55298k     0   0:00:02  0:00:02 --:--:-- 62346k

```
### Step 2: Build Package

- **Command**: `nix build --print-build-logs --no-link --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).deskreen'`
- **Status**: Exit Code: 0

Package Build Logs
```
these 4 derivations will be built:
  /nix/store/awjyc3jpd8fhnc7bx17pcnhpsrhj4mic-deskreen-3.2.1-fhsenv-rootfs.drv
  /nix/store/xdx4aswgjh30xl82pisr8h3r8viiivz4-deskreen-3.2.1-bwrap.drv
  /nix/store/jipws3dz6iyldnwg0348z8f53v82n0k0-deskreen-3.2.1.drv
  /nix/store/j7vwkgadm725xgl3pf1z7xz32c4681wg-deskreen-3.2.1.drv
building '/nix/store/awjyc3jpd8fhnc7bx17pcnhpsrhj4mic-deskreen-3.2.1-fhsenv-rootfs.drv'...
deskreen> structuredAttrs is enabled
deskreen> Warning: Schema ?org.gnome.system.locale? has path ?/system/locale/?.  Paths starting with ?/apps/?, ?/desktop/? or ?/system/? are deprecated.
deskreen> Warning: Schema ?org.gnome.system.proxy? has path ?/system/proxy/?.  Paths starting with ?/apps/?, ?/desktop/? or ?/system/? are deprecated.
deskreen> Warning: Schema ?org.gnome.system.proxy.http? has path ?/system/proxy/http/?.  Paths starting with ?/apps/?, ?/desktop/? or ?/system/? are deprecated.
deskreen> Warning: Schema ?org.gnome.system.proxy.https? has path ?/system/proxy/https/?.  Paths starting with ?/apps/?, ?/desktop/? or ?/system/? are deprecated.
deskreen> Warning: Schema ?org.gnome.system.proxy.ftp? has path ?/system/proxy/ftp/?.  Paths starting with ?/apps/?, ?/desktop/? or ?/system/? are deprecated.
deskreen> Warning: Schema ?org.gnome.system.proxy.socks? has path ?/system/proxy/socks/?.  Paths starting with ?/apps/?, ?/desktop/? or ?/system/? are deprecated.
building '/nix/store/xdx4aswgjh30xl82pisr8h3r8viiivz4-deskreen-3.2.1-bwrap.drv'...
building '/nix/store/jipws3dz6iyldnwg0348z8f53v82n0k0-deskreen-3.2.1.drv'...
building '/nix/store/j7vwkgadm725xgl3pf1z7xz32c4681wg-deskreen-3.2.1.drv'...
deskreen> Running phase: patchPhase
deskreen> Running phase: updateAutotoolsGnuConfigScriptsPhase
deskreen> Running phase: configurePhase
deskreen> no configure script, doing nothing
deskreen> Running phase: installPhase
deskreen> Running phase: fixupPhase
deskreen> shrinking RPATHs of ELF executables and libraries in /nix/store/raadnjd1cf2sx7sxzynl8p9kzg5hii4v-deskreen-3.2.1
deskreen> checking for references to /build/ in /nix/store/raadnjd1cf2sx7sxzynl8p9kzg5hii4v-deskreen-3.2.1...
deskreen> patching script interpreter paths in /nix/store/raadnjd1cf2sx7sxzynl8p9kzg5hii4v-deskreen-3.2.1

```
