From: "HonbraDev" <HonbraDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: invidious: all Innertube requests fail with status code 400
Date: Thu, 23 Jul 2026 19:04:18 +0000
Message-ID: <544966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544966
X-GitHub-Login: HonbraDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

All Innertube requests fail with status code 400. New videos don't appear in the subscriptions feed, searching gives an error page.

### Steps to reproduce

Search for anything using the search bar.

### Expected behaviour

The request succeeds. New videos appear in the subscriptions feed, search returns results.

### Screenshots

https://github.com/user-attachments/assets/949c2371-c156-40f1-8579-7a8038680d35

### Relevant log output
```console
2026-07-23 18:28:09 UTC [error] RefreshChannelsJob: UCSWMraguMlNanVQgseTTr_Q : Error: non 200 status code. Youtube API returned status code 400. See <a href="https://docs.invidious.io/youtube-errors-explained/"> https://docs.invidious.io/youtube-errors-explained/</a> for troubleshooting.
2026-07-23 18:28:09 UTC [error] RefreshChannelsJob: UCSWMraguMlNanVQgseTTr_Q fiber : backing off for 00:02:00s
```
### Additional context

Upstream issue: https://github.com/iv-org/invidious/issues/5817
Hotfix commit: https://github.com/iv-org/invidious/commit/adfec7646b80ab3e68d7e854730986b46726bff9

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.39, NixOS, 26.05 (Yarara), 26.05.20260719.fd14620`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/store/m0chqc0bmfxhjfpilx67cph63kn7gd11-source`

### Notify maintainers

@999eagle @GaetanLepage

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
GitHub: https://github.com/NixOS/nixpkgs/issues/544966
