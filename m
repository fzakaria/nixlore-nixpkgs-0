From: "Peronia" <Peronia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: homepage-dashboard: Dashboard styles are destroyed after a server restart
Date: Tue, 04 Nov 2025 14:52:39 +0000
Message-ID: <458494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458494
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When I build homepage, all is fine. The build is successful and afterwards I can see my dashboard.
When I restart the server, the layout is destroyed. All services are configured, but the layout get completly busted.
When I build again, this repeats.
I'm willing to post any configs here but as of now I don't want this, it can quickly become confusing.

### Steps to reproduce

Build a homapage dashboard (with styles/settings) and restart the server

### Expected behaviour

The dashbords style should be the same between restarts

### Screenshots

How it should look (failed apis ok, only styles get destroyed):

https://github.com/user-attachments/assets/d2662076-8bd9-440c-8539-bbb1f9f5519b

How it looks after a restart:

https://github.com/user-attachments/assets/43b542d8-9e0a-4072-aa7a-2700bbe7d74c

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.11-4-pve, NixOS, 25.11 (Xantusia), 25.11.20251028.08dacfc`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos"`
 - nixpkgs: `not found`

### Notify maintainers

@parthiv-krishna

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
GitHub: https://github.com/NixOS/nixpkgs/issues/458494
