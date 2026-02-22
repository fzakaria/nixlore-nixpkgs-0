From: "fjrodriguez" <fjrodriguez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sabnzbd: not working port 8080
Date: Sun, 22 Feb 2026 09:53:23 +0000
Message-ID: <492988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/492988
X-GitHub-Login: fjrodriguez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

I have this settings:

services.sabnzbd = {
  enable = true;
  group = "media";
  openFirewall = true;
};

I see that the port 8080 is listening:

tcp   LISTEN 0      5                        127.0.0.1:8080       0.0.0.0:*    users:(("python3.13",pid=1321,fd=7))       

But I can't access to the server port. The browser says that the port is blocked. With other similar services: radarr, sonarrr, deluge, jellyfin I don't have any problem with similar configuration.            




### Steps to reproduce

in configuration.nix:

services.sabnzbd = {
  enable = true;
  group = "media";
  openFirewall = true;
};

I rebuild an no problem. The browser says that the port is blocked.

### Expected behaviour

In the browser would show the webui in the port 8080

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.02 MiB download, 0.06 MiB unpacked):
  /nix/store/nyb412rmpdv4wx11vvs499mqggzzdv22-stdenv-linux
copying path '/nix/store/nyb412rmpdv4wx11vvs499mqggzzdv22-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.73, NixOS, 25.11 (Xantusia), 25.11.20260220.c217913`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/59c65vmrl55gcgqaam9pxrcvqkrgvd9g-source`

I use flakes instead channels. I use 25.11 packages.

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/492988
