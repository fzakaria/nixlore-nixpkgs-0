From: "kha20240826" <kha20240826@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: awscli2: building takes forever
Date: Fri, 10 Oct 2025 08:48:21 +0000
Message-ID: <450617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450617
X-GitHub-Login: kha20240826
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Hello,

When using awscli2 package in github action CI/CD build takes forever and get stuck for several minutes, one of my team mate told me last time it gets to 10 minutes with no error logs or else.

I've reproduce it in a personal repository so we can see

https://github.com/kha20240826/nix-gaction-awscli/actions/runs/18401262504/job/52430856372#step:3:235



### Steps to reproduce

Everything is here

https://github.com/kha20240826/nix-gaction-awscli/actions/runs/18401262504/workflow

### Expected behaviour

I suppose the build should not get stuck

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

We're running it on an ubuntu based docker image

https://github.com/marketplace/actions/install-nix
https://github.com/marketplace/actions/nix-shell

### Notify maintainers

@bhipple @davegallant @bryanasdev000 @devusb @anthonyroussel 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/450617
