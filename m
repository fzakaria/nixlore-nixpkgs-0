From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-backup-extractor: 0-unstable-2025-01-15 -> 0-unstable-2025-10-27
Date: Tue, 23 Dec 2025 02:50:44 +0000
Message-ID: <472875.c3684859424@nixpkgs.nixlore.dev>
In-Reply-To: <472875@nixpkgs.nixlore.dev>
References: <472875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472875#issuecomment-3684859424
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #472875
- Attribute: `android-backup-extractor`
- System: `x86_64-linux`

### Step 1: Build Source (`.src`)

- **Command**: `nix build --print-build-logs --no-link --substituters '' --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).android-backup-extractor.src'`
- **Status**: Exit Code: 0

Source Build Logs
```
this derivation will be built:
  /nix/store/rb1ig95m4xqhlv1lw10rnskkf1j6wxy9-abe-540a57d.jar.drv
building '/nix/store/rb1ig95m4xqhlv1lw10rnskkf1j6wxy9-abe-540a57d.jar.drv'...
abe> structuredAttrs is enabled
abe> 
abe> trying https://github.com/nelenkov/android-backup-extractor/releases/download/latest/abe-540a57d.jar
abe>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
abe>                                  Dload  Upload   Total   Spent    Left  Speed
abe>   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
abe> 100  4086k 100  4086k   0     0  9033k     0  --:--:-- --:--:-- --:--:-- 20742k

```
### Step 2: Build Package

- **Command**: `nix build --print-build-logs --no-link --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).android-backup-extractor'`
- **Status**: Exit Code: 0

Package Build Logs
```
this derivation will be built:
  /nix/store/v8qgq759sb9i3g0bf8rm4jssx5y4wlbh-android-backup-extractor-0-unstable-2025-10-27.drv
building '/nix/store/v8qgq759sb9i3g0bf8rm4jssx5y4wlbh-android-backup-extractor-0-unstable-2025-10-27.drv'...
android-backup-extractor> Running phase: patchPhase
android-backup-extractor> Running phase: updateAutotoolsGnuConfigScriptsPhase
android-backup-extractor> Running phase: installPhase
android-backup-extractor> Running phase: fixupPhase
android-backup-extractor> shrinking RPATHs of ELF executables and libraries in /nix/store/wgpjij6sk6gjglbkw51mw9wg51amyf2w-android-backup-extractor-0-unstable-2025-10-27
android-backup-extractor> checking for references to /build/ in /nix/store/wgpjij6sk6gjglbkw51mw9wg51amyf2w-android-backup-extractor-0-unstable-2025-10-27...
android-backup-extractor> patching script interpreter paths in /nix/store/wgpjij6sk6gjglbkw51mw9wg51amyf2w-android-backup-extractor-0-unstable-2025-10-27
android-backup-extractor> stripping (with command strip and flags -S -p) in  /nix/store/wgpjij6sk6gjglbkw51mw9wg51amyf2w-android-backup-extractor-0-unstable-2025-10-27/lib /nix/store/wgpjij6sk6gjglbkw51mw9wg51amyf2w-android-backup-extractor-0-unstable-2025-10-27/bin

```
