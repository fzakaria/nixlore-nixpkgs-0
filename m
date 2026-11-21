From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: paperless-ngx
Date: Sat, 21 Nov 2026 04:30:06 +0000
Message-ID: <591148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/591148
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Enable the NixOS module, which builds `paperless-ngx` (not sure why it isn't cached). I have said module configured, but I don't think it should be relevant in this case.

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

Unknown (How does one see results for previous versions?)

### Relevant log output

```console
Field can not be longer than 65536 characters
```

### Additional context

Started happening as of paperless-ngx 3.4.X and still happening in 3.5.0. v3.5.1 hasn't hit unstable yet.

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.18.60, NixOS, 26.11 (Zokor), 26.11.20261101.0bb2eed`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.35.3`
- nixpkgs: `/nix/store/x85g4cmcjva68vjxn3wr5j3mabvx0jk4-source`

### Notify maintainers

@leona-ya @SuperSandro2000 @erikarvstedt

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/591148
