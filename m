From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?wl-clipboard-rs:_doesn=E2=80=99t_appear_on_search.nixos.org?=
Date: Mon, 03 Nov 2025 06:24:42 +0000
Message-ID: <458001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458001
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

The query:

https://search.nixos.org/packages?channel=unstable&query=wl-clipboard-rs

yields no results on `unstable`, although the same query on `25.05` finds it:

https://search.nixos.org/packages?channel=25.05&query=wl-clipboard-rs

It is available to be searched and installed from the cli:
```
❯ nix search nixpkgs#wl-clipboard-rs ^
* legacyPackages.x86_64-linux.wl-clipboard-rs (0.9.2)
  Command-line copy/paste utilities for Wayland, written in Rust
```
```
❯ nix run nixpkgs#wl-clipboard-rs -- -h
Usage: /nix/store/5gniplgj7sdjx0rxd61b3ganc054zzg5-wl-clipboard-rs-0.9.2/bin/wl-clip [OPTION] [FILE]...
Access Wayland clipboard for reading or writing, with an xclip interface.

  -i, -in          read text into the clipboard from the standard input or files (default)
  -o, -out         print the contents of the clipboard to standard output
  -l, -loops       number of paste requests to serve before exiting
  -h, -help        show this message
      -selection   clipboard type to access, "primary" (default) or "clipboard"
      -target      set the MIME type to request or set
      -rmlastnl    trim the last newline character
      -version     show version information
      -silent      output errors only, run in background (default)
      -quiet       run in foreground
      -verbose     run in foreground, show verbose messages

Unsupported xclip options:
  -d, -display
  -f, -filter
      -selection secondary, buffer-cut
      -noutf8
```
### Steps to reproduce

Visit https://search.nixos.org/packages?channel=unstable&query=wl-clipboard-rs

### Expected behaviour

The package should appear in the search.

### Screenshots

https://github.com/user-attachments/assets/e7851585-f940-4373-a90f-a020172e4236

https://github.com/user-attachments/assets/ec1d6d0c-6a0f-4ed1-9a01-ef9c3f91b791

### Relevant log output
```console

```
### Additional context

Not sure if this is a transient state on search.nixos.org, or if it is supposed to appear under a different namespace. At any rate, I thought you should know.

### System metadata
```
❯ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.6, NixOS, 25.11 (Xantusia), 25.11.20251031.2fb006b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/xjjq52iwslhz6lbc621a31v0nfdhr5ks-source`
 ```
### Notify maintainers

@thiagokokada
@donovanglover

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/458001
