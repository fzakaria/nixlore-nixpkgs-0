From: "dastarruer" <dastarruer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: webkitgtk_4_1: Tauri app renders incorrectly
Date: Tue, 07 Jul 2026 20:50:25 +0000
Message-ID: <539384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539384
X-GitHub-Login: dastarruer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Trying to build and run <https://github.com/readest/readest> from source using the [provided devshell](https://github.com/readest/readest/blob/main/ops/flake.nix) results in this unstyled output:

https://github.com/user-attachments/assets/a4a4f1b3-4925-4c5e-8e7a-e1ab3131f5cd

### Steps to reproduce

1. Clone <https://github.com/readest/readest>
2. Run `nix develop ./ops` from project root
3. Run `pnpm tauri dev`

### Expected behaviour

Expected output:

https://github.com/user-attachments/assets/69a58d6c-1323-4e62-a064-0c2d90bf0732

### Screenshots

_No response_

### Relevant log output
```console
Finished `dev` profile [unoptimized + debuginfo] target(s) in 25.93s
warning: the following packages contain code that will be rejected by a future version of Rust: proc-macro-error2 v2.0.1
note: to see what the problems were, use the option `--future-incompat-report`, or run `cargo report future-incompatibilities --id 1`
     Running `/home/dastarruer/Documents/dev/readest/target/debug/Readest`
[native-bridge] secret service init failed: Platform failure: DBus error: The name is not activatable
[2026-07-07][20:49:08][readestlib][INFO] Allowed directory in fs_scope: "/home/dastarruer/Documents/dev/readest/target/debug"
[2026-07-07][20:49:08][readestlib][INFO] Allowed directory in asset_protocol_scope: "/home/dastarruer/Documents/dev/readest/target/debug"
 GET / 200 in 1751ms (next.js: 317ms, proxy.ts: 123ms, application-code: 1311ms)
GStreamer element appsink not found. Please install it.
[browser] Image with src "asset://localhost/%2Fhome%2Fdastarruer%2F.local%2Fshare%2Fcom.bilingify.readest%2FReadest%2FBooks%2Fd643400f66d479d4333d45b0dcd82eb6%2Fcover.png" was detected as the Largest Contentful Paint (LCP). Please add the `loading="eager"` property if this image is above the fold.
Read more: https://nextjs.org/docs/app/api-reference/components/image#loading
[browser] Image with src "asset://localhost/%2Fhome%2Fdastarruer%2F.local%2Fshare%2Fcom.bilingify.readest%2FReadest%2FBooks%2F1b7701f9c020695a97264c4c918df06c%2Fcover.png" was detected as the Largest Contentful Paint (LCP). Please add the `loading="eager"` property if this image is above the fold.
Read more: https://nextjs.org/docs/app/api-reference/components/image#loading
[browser] Image with src "asset://localhost/%2Fhome%2Fdastarruer%2F.local%2Fshare%2Fcom.bilingify.readest%2FReadest%2FBooks%2Fb9d32ddc165b2a4062c7e21efd618a4c%2Fcover.png" was detected as the Largest Contentful Paint (LCP). Please add the `loading="eager"` property if this image is above the fold.
Read more: https://nextjs.org/docs/app/api-reference/components/image#loading
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.94, NixOS, 26.11 (Zokor), 26.11.20260705.d407951`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/wlk9a5827bc2pdqisypjkgcv5j72xia8-source`

### Notify maintainers

@jtojnar @bobby285271

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/539384
