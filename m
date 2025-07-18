From: "MatthiasvB" <MatthiasvB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: perl5 or related
Date: Fri, 18 Jul 2025 17:19:45 +0000
Message-ID: <426445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426445
X-GitHub-Login: MatthiasvB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Steps to reproduce

I have updated my flake inputs and am rebuilding my homeserver config. It is using mostly current 25.05 and perhaps a few things from unstable strewn in. The build fails with a very cryptic error message, which I'm unable to get much info out of.

I have no idea why that particular derivation is built or why it fails. If somebody could provide hints how I can generate more useful information for a reproduction, I'm all ears. Unfortunately, my config is extensive and not public, so a direct reproduction using my config won't be possible

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
❯ nixos-rebuild switch --flake . --use-remote-sudo
building the system configuration...
error:
       … while setting up the build environment

       error: getting attributes of path '/nix/store/adsaw3miv0xqql592jy07drj6r1r2rpp-perl5.40.0-HTML-Tagset-3.20': No such file or directory
```

### Additional context

I'm running off a nixpkgs fork with minimal modifications to the meilisearch module. I doubt that causes interference. The branch was rebased on nixos-25.05 (at 18th of July 2025 at 17.15 UTC)

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.32, NixOS, 25.05 (Warbler), 25.05.20250610.99c88fc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/xbj3s3r2bcn9q4n893pqh9xq0n9id49d-source`

### Notify maintainers




### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/426445
