From: "xenicle" <xenicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: claude-code: (2.1.88) error 404 when trying to nixos-rebuild
Date: Thu, 02 Apr 2026 09:18:20 +0000
Message-ID: <505962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505962
X-GitHub-Login: xenicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When I try to `nixos-rebuild` with unstable claude-caude I get 404 error when it try to get `https://registry.npmjs.org/@anthropic-ai/claude-code/-/claude-code-2.1.88.tgz`

### Steps to reproduce

add claude-code to environment.systemPackages and try a nixos-rebuild

### Expected behaviour

no failure with error 404 when nixos-rebuild with unstable claude-code

### Screenshots

_No response_

### Relevant log output

```console
building the system configuration...
error: Cannot build '/nix/store/bswvr21nn38nyrr7f7ijsan7j9z82zal-source.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/1dn3jz6sj5xr9c8zqw5b1rlzd8n5lh49-source
       Last 18 log lines:
       > structuredAttrs is enabled
       >
       > trying https://registry.npmjs.org/@anthropic-ai/claude-code/-/claude-code-2.1.88.tgz
       >   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
       >                                  Dload  Upload  Total   Spent   Left   Speed
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries
       > Warning: left.
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download source from any mirror
       For full logs, run:
         nix log /nix/store/bswvr21nn38nyrr7f7ijsan7j9z82zal-source.drv
error: Cannot build '/nix/store/5d2q4rq44q4dg0c6gas9z44kr35p78hl-claude-code-2.1.88.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/ihph9p2b60hgm9ymiql6j4mrm8119vnf-claude-code-2.1.88
error: Cannot build '/nix/store/dpnmpnh5kn4jcprzq8h2771jszvrpc28-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/yn9ya53n8nycgv33irmmbbv51mxm9kbp-system-path
```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.12.78, NixOS, 25.11 (Xantusia), 25.11.20260401.bcd464c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"musnix, nixos-25.11, nixos-unstable"`
 - nixpkgs: `/nix/store/4fs75lk37ssknyq7m39hals581izzd3i-source`

### Notify maintainers

    @adeci @malob @markus1189 @omarjatoi @xiaoxiangmoe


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
GitHub: https://github.com/NixOS/nixpkgs/issues/505962
