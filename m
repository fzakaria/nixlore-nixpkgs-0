From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kubectl-df-pv: Not callable as `kubectl df-pv`
Date: Mon, 07 Dec 2026 09:39:41 +0000
Message-ID: <598679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/598679
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

When installing `kubectl-df-pv` via lix/nix-darwin the resulting binary is only callable as `df-pv` not as `kubectl df-pv` which is surprising.

As far as I can tell, that is, because the package does not install a binary named `kubectl-df-pv` but only one named `df-pv`.

Is that correct? If so, any reason not to change that? For the usability would be far nicer if the plugin followed the convention laid out by other plugins.

Also, I would be happy to provide a pull request to change this.

### Steps to reproduce

```nix
environment.systemPackages = with pkgs; [
  kubectl-df-pv # df like display for persistent volumes. Confusingly called as `df-pv` not `kubectl df-pv`
]
```



### Minimal reproducer

```nix

```

### Expected behaviour

Should create a binary `kubectl-df-pv` so the plugin is callable as `kubectl df-pv`.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 27.2.0, macOS 27.2.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Lix, like Nix) 2.96.0
System type: aarch64-darwin
Additional system types: aarch64-darwin, x86_64-darwin
Features: signed-caches, gc
System configuration file: /etc/nix/nix.conf
User configuration files: /Users/dwt/.config/nix/nix.conf:/Users/dwt/.nix-profile/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/4apf9g24i1r35ybzvbhk9d33hhaqmsvb-lix-2.96.0/share`
 - nixpkgs: `/nix/store/xq4ak5n54ijwm70j6z20pmicvfkjmz0f-source`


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
GitHub: https://github.com/NixOS/nixpkgs/issues/598679
