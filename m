From: "AinRyzen" <AinRyzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Geary & Grayjay: Geary Crashing & Grajay not compiling
Date: Sun, 31 May 2026 21:42:56 +0000
Message-ID: <526519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526519
X-GitHub-Login: AinRyzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

# Geary  
So I run Geary and it works for the most part. I can't actually tell when it's happening, but it crashes with the following error. It worked in 25.11, which is why I'm currently reverting to 25.11 and might try again next week.

```
*[wrn] 23:27:01.0196 Gdk:Failed to read portal settings: GDBus.Error:org.freedesktop.DBus.Error.AccessDenied: Portal operation not allowed: Unable to open /proc/61709/root
*[wrn] 23:27:01.0378 geary:application-certificate-manager.vala:58: No GCR slot URIs found, GCR certificate pinning unavailable
bwrap: Unexpected capabilities but not setuid, old file caps config?
![err] 23:27:02.0297 [no domain]:Failed to fully launch dbus-proxy: Child process exited with code 1
Aborted (core dumped) geary
```

# Grayjay

Also, Grayjay is not compiling correctly. It's stuck at 

```
these 4 derivations will be built:
  /nix/store/bsms53vkackfby0b27rsbvw9db7ag6f5-source.drv
  /nix/store/3rqxdn0ypvjkj9nyd6lxw2c8a2zc1v8s-grayjay-frontend-17-npm-deps.drv
  /nix/store/l2xijfxgib7aiinyybidp7bz1l34j9hj-grayjay-frontend-17.drv
  /nix/store/gk2c74hswyr894bkzkhgzviiik4labnv-grayjay-17.drv
building '/nix/store/bsms53vkackfby0b27rsbvw9db7ag6f5-source.drv'...
structuredAttrs is enabled
exporting https://gitlab.futo.org/videostreaming/Grayjay.Desktop.git (rev refs/tags/17) into /nix/store/3dkfxazng644jyq7cwvx4cz2k606bh71-source
Git LFS initialized.
Initialized empty Git repository in /nix/store/3dkfxazng644jyq7cwvx4cz2k606bh71-source/.git/
remote: Enumerating objects: 1188, done.
remote: Counting objects: 100% (1188/1188), done.
remote: Compressing objects: 100% (1053/1053), done.
remote: Total 1188 (delta 137), reused 972 (delta 80), pack-reused 0 (from 0)
Receiving objects: 100% (1188/1188), 74.61 MiB | 502.00 KiB/s, done.
Resolving deltas: 100% (137/137), done.
From https://gitlab.futo.org/videostreaming/Grayjay.Desktop
 * tag               17         -> FETCH_HEAD
```

### Steps to reproduce

# Geary  
1. Install Geary from Nixpkgs 26.05 on your system 
2. Launch Geary from the terminal:get geary from 26.05, run it, and click a button 

# Grayjay
1. Try to install Grayjay from Nixpkgs 26.05 or 25.11 on your system 


### Expected behaviour

# Geary 
- Not crashing

# Grayjay
- Compiling

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I don't have time to read most of the assertion text. I'm filing a bug report, not a government form. Please either:

- Tone down the number/length of these assertions, or
- Provide a short summary of who should actually be affected by them

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.91, NixOS, 26.05 (Yarara), 26.05.20260529.e8e446a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/mkjiaa6rqz1rxl9w8h1q56w1kc59ifb7-source`

also Hyprland/Wayland


### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/526519
