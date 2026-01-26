From: "ipsavitsky" <ipsavitsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: silverbullet: plugs not packaged with the server
Date: Mon, 26 Jan 2026 12:33:28 +0000
Message-ID: <483982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483982
X-GitHub-Login: ipsavitsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

After installing silverbullet from nixpkgs-unstable the plugs that written in typescript and packaged separately from the server (at least from v2.1.0) do not load which makes navigating the instance impossible. A little bit more information on the [silverbullet community topic](https://community.silverbullet.md/t/plugs-not-loading-after-update/3789)

### Steps to reproduce

1) Add silverbullet to you configuration
```nix
# granted that your pkgs is from `nixpkgs-unstable`
# mine are c96205e88976b5b0ef10c987233d77a7eea29d8c
services.silverbullet.enable = true;
```
2) go to `localhost:3000`. There might be some leftover plugs still working, so reload the page by adding `?reloadClient=1` at the end

### Expected behaviour

silverbullet with plugs, so navigation, home button and command picker work

### Screenshots

_No response_

### Relevant log output

```console
(all in the mentioned community post)
```

### Additional context

_No response_

### System metadata

```
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.65, NixOS, 25.11 (Xantusia), 25.11.20260122.078d69f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32.4`
 - nixpkgs: `/nix/store/ws6jqxhhvy2nzjqmp7h8a1546ygrsfk6-source`
```
The nixpkgs mentioned in system-metadata points to the general nixpkgs I use on my deployment. I mentioned the nixpkgs version I use to get the silverbullet package above

### Notify maintainers

@aorith 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/483982
